/**
 * @fileoverview Appeal status for the Appeal Recommendation screen (appeal review part 2; spec
 * Indiana_Tax_Expert/docs/superpowers/specs/2026-10-03-appeal-review-workflow-design.md §8): the county's appeal list
 * reconciled with the board record, read from the virtual entity "Parcel Appeal Statuses" (view
 * indiana_tax.vwParcelAppealStatus, where the board record wins) and rolled up per property here.
 *
 * Shown beside the recommendation only. The appeal list never feeds the recommendation, the triage or any figure
 * (user rule 2026-10-01): nothing here is read by the rule, and the list view never joins it.
 */
import { RunView } from '@memberjunction/core';
import { reasoningRows } from '../PropertySearch/appeal-reasoning';

export const PARCEL_APPEAL_STATUSES_ENTITY = 'Parcel Appeal Statuses';
/** Two years of statuses (about 3,800 Marion rows a year today); the cap is a tripwire. */
export const STATUS_MAX_ROWS = 30000;

export type StatusCode = 'at-ibtr' | 'reduced' | 'increased' | 'sustained' | 'withdrawn' | 'board-pending' | 'withdrawal-pending'
  | 'open-reduction-entered' | 'open' | 'closed-reduced' | 'closed-no-change' | 'not-appealed';

/** Most advanced first: a property's status is that of its most advanced parcel. */
export const STATUS_PRIORITY: StatusCode[] = ['at-ibtr', 'reduced', 'board-pending', 'open-reduction-entered', 'open', 'increased',
  'sustained', 'closed-reduced', 'withdrawal-pending', 'withdrawn', 'closed-no-change', 'not-appealed'];

const BASE_LABEL: Record<StatusCode, string> = {
  'at-ibtr': 'At IBTR', 'reduced': 'Reduced', 'increased': 'Increased', 'sustained': 'Sustained', 'withdrawn': 'Withdrawn',
  'board-pending': 'Board recommendation pending', 'withdrawal-pending': 'Withdrawal pending', 'open-reduction-entered': 'Open, reduction entered',
  'open': 'Open', 'closed-reduced': 'Closed, reduced (county list)', 'closed-no-change': 'Closed, no change (county list)', 'not-appealed': 'Not appealed',
};

/** The document a status comes from: the board's Form 115 batch (title and link), else the county list (title; no public link). */
export interface StatusDocument { title: string; url: string | null }

export interface ParcelStatus {
  gis: string; year: number; code: StatusCode; changePct: number | null; source: string | null;
  listAsOf: string | null; listDisagrees: boolean; exemptionFiled: boolean; document: StatusDocument | null;
}

export interface PropertyStatus {
  code: StatusCode; text: string; changePct: number | null; source: string | null; listAsOf: string | null; listDisagrees: boolean;
  exemptionFiled: boolean; appealedCount: number; memberCount: number; document: StatusDocument | null;
  /** Each member's own status, in the order given. */
  members: Array<{ gis: string; code: StatusCode; text: string; document: StatusDocument | null }>;
}

const pctText = (p: number): string => `${p < 0 ? '−' : '+'}${Math.abs(Math.round(p * 100))}%`;

/**
 * "Reduced 28%", "Open, reduction entered (−34%)", "Board recommendation pending (−8%)", "Not appealed". A withdrawal can
 * follow a change made before the hearing (an assessor's correction); the change is measured from the value appealed, so
 * it says so: "Withdrawn after a reduction (−42%)". ("Sustained" is always no change: the view classifies a ratified
 * valuation against the same baseline.)
 */
export function statusLabel(code: StatusCode, changePct: number | null): string {
  const base = BASE_LABEL[code] ?? code;
  if (changePct == null || Math.round(changePct * 100) === 0) return base;
  if (code === 'reduced' || code === 'increased') return `${base} ${Math.abs(Math.round(changePct * 100))}%`;
  if (code === 'board-pending' || code === 'open-reduction-entered' || code === 'closed-reduced') return `${base} (${pctText(changePct)})`;
  if (code === 'withdrawn') return `${base} after ${changePct < 0 ? 'a reduction' : 'an increase'} (${pctText(changePct)})`;
  return base;
}

const text = (v: unknown): string | null => (v == null || String(v).trim() === '' ? null : String(v));

/** The board batch when the status is the board's (or the IBTR's), else the county list; none for "Not appealed". */
function statusDocument(r: Record<string, unknown>): StatusDocument | null {
  const source = text(r['Source']);
  if (source === 'Board record' || source === 'IBTR') {
    const title = text(r['BoardSourceTitle']); const url = text(r['BoardSourceURL']);
    return title || url ? { title: title ?? source, url } : null;
  }
  if (source === 'County list') { const title = text(r['ListSourceTitle']); return title ? { title, url: null } : null; }
  return null;
}

const isCode = (v: string): v is StatusCode => v in BASE_LABEL;

/** The statuses of the year and the year before, keyed "gis|year". Throws on a failed or capped read. */
export async function fetchAppealStatuses(rv: RunView, year: number): Promise<Map<string, ParcelStatus>> {
  const y = Math.trunc(year);
  const res = await rv.RunView<Record<string, unknown>>({
    // Marion only: the screen is Marion's, and a GIS number is unique only within a county (final review).
    EntityName: PARCEL_APPEAL_STATUSES_ENTITY, ExtraFilter: `AssessmentYear IN (${y - 1}, ${y}) AND CountyNumber = 49`,
    Fields: ['GISParcelNumber', 'AssessmentYear', 'StatusCode', 'ChangePct', 'Source', 'ListAsOf', 'ListDisagrees', 'ExemptionFiled',
      'BoardSourceTitle', 'BoardSourceURL', 'ListSourceTitle'],
    MaxRows: STATUS_MAX_ROWS, ResultType: 'simple',
  });
  const out = new Map<string, ParcelStatus>();
  for (const r of reasoningRows(PARCEL_APPEAL_STATUSES_ENTITY, res, STATUS_MAX_ROWS)) {
    const code = String(r['StatusCode']);
    if (!r['GISParcelNumber'] || !isCode(code)) continue;
    const s: ParcelStatus = {
      gis: String(r['GISParcelNumber']), year: Number(r['AssessmentYear']), code, changePct: r['ChangePct'] == null ? null : Number(r['ChangePct']),
      source: r['Source'] == null ? null : String(r['Source']), listAsOf: r['ListAsOf'] == null ? null : String(r['ListAsOf']).slice(0, 10),
      listDisagrees: !!r['ListDisagrees'], exemptionFiled: !!r['ExemptionFiled'], document: statusDocument(r),
    };
    out.set(`${s.gis}|${s.year}`, s);
  }
  return out;
}

/** One status for a property from its parcels' GIS numbers: the most advanced parcel's, with "n of m parcels" when several. */
export function rollUpStatus(gisNumbers: string[], year: number, statuses: Map<string, ParcelStatus>): PropertyStatus {
  const gis = gisNumbers.filter((g) => g && g !== '—');
  const members = gis.map((g) => {
    const s = statuses.get(`${g}|${year}`);
    return { gis: g, status: s, code: (s?.code ?? 'not-appealed') as StatusCode };
  });
  const lead = [...members].sort((a, b) => STATUS_PRIORITY.indexOf(a.code) - STATUS_PRIORITY.indexOf(b.code))[0];
  const code = lead?.code ?? 'not-appealed';
  const appealedCount = members.filter((m) => m.code !== 'not-appealed').length;
  const base = statusLabel(code, lead?.status?.changePct ?? null);
  return {
    code, changePct: lead?.status?.changePct ?? null, source: lead?.status?.source ?? null, listAsOf: lead?.status?.listAsOf ?? null,
    listDisagrees: members.some((m) => m.status?.listDisagrees), exemptionFiled: members.some((m) => m.status?.exemptionFiled),
    appealedCount, memberCount: members.length, document: lead?.status?.document ?? null,
    text: members.length > 1 && appealedCount > 0 ? `${base} (${appealedCount} of ${members.length} parcels)` : base,
    members: members.map((m) => ({ gis: m.gis, code: m.code, text: statusLabel(m.code, m.status?.changePct ?? null), document: m.status?.document ?? null })),
  };
}
