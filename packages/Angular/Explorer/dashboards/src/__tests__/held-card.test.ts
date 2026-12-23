import { describe, it, expect, vi } from 'vitest';
import { COUNTY_CARD_SEARCH_URL, openCard } from '../AppealRecommendations/held-card';
import type { CardTab, HeldCardDeps, HeldCardRead } from '../AppealRecommendations/held-card';

// Invented: no real parcel or card.
const GIS = '9990001';
const held: HeldCardRead = { held: true, pdfBase64: 'JVBERi0xLjMK', retrievedAt: '2026-08-25T14:03:11.000Z', title: 'Card 9990001', fileName: 'card.pdf', contentHash: 'a'.repeat(64) };

function deps(read: HeldCardDeps['read'], tab: CardTab | null = { navigate: vi.fn(), close: vi.fn() }): HeldCardDeps & { tab: CardTab | null } {
  return { tab, read, openTab: vi.fn(() => tab), pdfUrl: vi.fn((b64: string) => `blob:${b64.length}`), copy: vi.fn().mockResolvedValue(undefined) };
}

describe('openCard', () => {
  it('opens the tab before the read, so the browser ties it to the click', async () => {
    const order: string[] = [];
    const d = deps(async () => { order.push('read'); return held; });
    (d.openTab as ReturnType<typeof vi.fn>).mockImplementation(() => { order.push('tab'); return d.tab; });
    await openCard(d, GIS);
    expect(order).toEqual(['tab', 'read']);
  });

  it('shows our held copy and says when it was retrieved', async () => {
    const d = deps(async () => held);
    const r = await openCard(d, GIS);
    expect(d.read).toBeDefined(); expect(d.pdfUrl).toHaveBeenCalledWith('JVBERi0xLjMK');
    expect(d.tab!.navigate).toHaveBeenCalledWith('blob:12');
    expect(r).toEqual({ opened: 'held', message: 'Opened our copy of the card for parcel 9990001, retrieved from the county on 2026-08-25.' });
    expect(d.copy).not.toHaveBeenCalled();
  });

  it('with no held copy, opens the county search page, copies the parcel number and says why', async () => {
    const d = deps(async () => ({ held: false, reason: 'No copy of this card is on file.' }));
    const r = await openCard(d, GIS);
    expect(d.tab!.navigate).toHaveBeenCalledWith(COUNTY_CARD_SEARCH_URL);
    expect(d.copy).toHaveBeenCalledWith(GIS);
    expect(r.opened).toBe('county');
    expect(r.message).toBe('No copy of this card is on file. Opened the county\'s search page; parcel number 9990001 is copied, ready to paste.');
  });

  it('when the read fails, still falls back to the county page and reports the failure', async () => {
    const d = deps(async () => { throw new Error('network down'); });
    const r = await openCard(d, GIS);
    expect(d.tab!.navigate).toHaveBeenCalledWith(COUNTY_CARD_SEARCH_URL);
    expect(r.opened).toBe('county'); expect(r.message).toMatch(/^Our copy could not be read \(network down\)\. Opened the county's search page/);
  });

  it('a held answer with no bytes or no retrieval date is not shown as held', async () => {
    for (const bad of [{ ...held, pdfBase64: undefined }, { ...held, retrievedAt: undefined }]) {
      const d = deps(async () => bad);
      expect((await openCard(d, GIS)).opened).toBe('county');
    }
  });

  it('when copying fails, the message does not claim the number was copied', async () => {
    const d = deps(async () => ({ held: false, reason: 'No copy of this card is on file.' }));
    (d.copy as ReturnType<typeof vi.fn>).mockRejectedValue(new Error('denied'));
    const r = await openCard(d, GIS);
    expect(r.message).toBe('No copy of this card is on file. Opened the county\'s search page; search there for parcel number 9990001.');
  });

  it('when the browser blocks the new tab, nothing is read and the message says so', async () => {
    const read = vi.fn(async () => held);
    const r = await openCard(deps(read, null), GIS);
    expect(read).not.toHaveBeenCalled();
    expect(r).toEqual({ opened: 'blocked', message: 'The browser blocked the new tab. Allow pop-ups for this site and try again.' });
  });

  it('a parcel with no 7-digit county number opens nothing', async () => {
    const d = deps(async () => held);
    expect(await openCard(d, null)).toEqual({ opened: 'none', message: 'This parcel has no county parcel number on file, so no card can be opened.' });
    expect(await openCard(d, '99-1')).toMatchObject({ opened: 'none' });
    expect(d.openTab).not.toHaveBeenCalled();
  });

  it('the county search address is the county\'s own page', () => expect(COUNTY_CARD_SEARCH_URL).toBe('https://maps.indy.gov/AssessorPropertyCards/'));
});
