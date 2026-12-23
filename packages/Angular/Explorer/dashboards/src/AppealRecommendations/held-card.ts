/**
 * @fileoverview The Card link of the Appeal Recommendation screen, also used by Property Search for Marion parcels.
 *
 * Marion County's report page serves a record card only to a request that arrives from the county's own search page;
 * any other request is sent to that search page (found 2026-12-22). A link from this screen therefore cannot open the
 * card. The link opens this project's held copy instead, through the HeldRecordCard.Read remote operation, and says
 * when that copy was retrieved. Where no copy can be given, it opens the county's search page with the parcel number
 * copied, and says why.
 *
 * Pure orchestration over injected seams (read, tab, blob address, clipboard) so it is tested without a browser.
 */
import type { IMetadataProvider } from '@memberjunction/core';
import { HeldRecordCardReadOperation } from '@memberjunction/core-entities';
import type { HeldRecordCardReadOutput } from '@memberjunction/core-entities';

/** The county's own search page: the fallback when no held copy can be shown. */
export const COUNTY_CARD_SEARCH_URL = 'https://maps.indy.gov/AssessorPropertyCards/';

export type HeldCardRead = HeldRecordCardReadOutput;
/** A tab opened during the click, pointed at its content once the read returns. */
export interface CardTab { navigate(url: string): void; close(): void; }
export interface HeldCardDeps {
  read(gis: string): Promise<HeldCardRead>;
  /** Must open the tab synchronously (inside the click), or the browser blocks it. Null when blocked. */
  openTab(): CardTab | null;
  /** An address the browser can show for the PDF bytes. */
  pdfUrl(pdfBase64: string): string;
  copy(text: string): Promise<void>;
}
export interface CardOpenResult { opened: 'held' | 'county' | 'blocked' | 'none'; message: string; }

const GIS_RE = /^\d{7}$/;

/** Opens the held copy of one parcel's card, or the county's search page when there is none. Never throws. */
export async function openCard(deps: HeldCardDeps, gis: string | null): Promise<CardOpenResult> {
  const g = (gis ?? '').trim();
  if (!GIS_RE.test(g)) return { opened: 'none', message: 'This parcel has no county parcel number on file, so no card can be opened.' };
  const tab = deps.openTab();
  if (!tab) return { opened: 'blocked', message: 'The browser blocked the new tab. Allow pop-ups for this site and try again.' };
  let why: string;
  try {
    const r = await deps.read(g);
    if (r.held && r.pdfBase64 && r.retrievedAt) {
      tab.navigate(deps.pdfUrl(r.pdfBase64));
      return { opened: 'held', message: `Opened our copy of the card for parcel ${g}, retrieved from the county on ${r.retrievedAt.slice(0, 10)}.` };
    }
    why = r.held ? 'Our copy came back incomplete.' : (r.reason ?? 'No copy of this card is on file.');
  } catch (e) {
    why = `Our copy could not be read (${e instanceof Error ? e.message : 'unknown error'}).`;
  }
  return countyFallback(deps, tab, g, why);
}

async function countyFallback(deps: HeldCardDeps, tab: CardTab, gis: string, why: string): Promise<CardOpenResult> {
  tab.navigate(COUNTY_CARD_SEARCH_URL);
  let copied = true;
  try { await deps.copy(gis); } catch { copied = false; }
  const tail = copied ? `parcel number ${gis} is copied, ready to paste.` : `search there for parcel number ${gis}.`;
  return { opened: 'county', message: `${why} Opened the county's search page; ${tail}` };
}

/** One read of the held card on the server. A failed call throws, so openCard falls back to the county page. */
export async function readHeldCard(p: IMetadataProvider, gis: string): Promise<HeldCardRead> {
  const r = await new HeldRecordCardReadOperation().Execute({ gisParcelNumber: gis }, { provider: p });
  if (!r.Success || !r.Output) throw new Error(r.ErrorMessage ?? 'unknown error');
  return r.Output;
}

/** A browser address for PDF bytes held in memory. */
export function pdfBlobUrl(pdfBase64: string): string {
  const bin = atob(pdfBase64);
  const bytes = new Uint8Array(bin.length);
  for (let i = 0; i < bin.length; i++) bytes[i] = bin.charCodeAt(i);
  return URL.createObjectURL(new Blob([bytes], { type: 'application/pdf' }));
}

/** The browser's own seams. The tab is opened blank inside the click and pointed at its content afterwards. */
export function browserCardDeps(p: IMetadataProvider): HeldCardDeps {
  return {
    read: (gis) => readHeldCard(p, gis),
    openTab: () => {
      const w = window.open('', '_blank');
      if (!w) return null;
      w.document.title = 'Opening card…';
      return { navigate: (url) => { w.location.href = url; }, close: () => w.close() };
    },
    pdfUrl: pdfBlobUrl,
    copy: (text) => navigator.clipboard.writeText(text),
  };
}
