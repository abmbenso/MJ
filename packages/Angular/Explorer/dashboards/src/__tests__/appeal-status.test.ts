import { describe, it, expect, vi } from 'vitest';
import { readFileSync } from 'node:fs';
import type { RunView } from '@memberjunction/core';
import { fetchAppealStatuses, rollUpStatus, statusLabel, PARCEL_APPEAL_STATUSES_ENTITY, STATUS_MAX_ROWS, STATUS_PRIORITY } from '../AppealRecommendations/appeal-status';

type Raw = Record<string, unknown>;
// Real rows of indiana_tax.vwParcelAppealStatus (2026-10-03): the list fixture's parcels plus one Marion row per other status.
const fx = JSON.parse(readFileSync(`${process.cwd()}/src/__tests__/fixtures/appeal-statuses.json`, 'utf8')) as { rows: Raw[] };
const ok = (Results: unknown[]) => ({ Success: true, Results });

describe('fetchAppealStatuses (appeal review part 2)', () => {
  it('one read of the year and the year before, simple rows with MaxRows, keyed by parcel and year', async () => {
    const runView = vi.fn().mockResolvedValue(ok(fx.rows));
    const map = await fetchAppealStatuses({ RunView: runView } as unknown as RunView, 2026);
    expect(runView.mock.calls[0][0]).toMatchObject({ EntityName: PARCEL_APPEAL_STATUSES_ENTITY, ExtraFilter: 'AssessmentYear IN (2025, 2026) AND CountyNumber = 49', MaxRows: STATUS_MAX_ROWS, ResultType: 'simple' });
    expect(map.get('3011174|2025')).toMatchObject({ code: 'reduced', changePct: -0.2837, source: 'Board record' });
    expect(map.get('1067282|2025')!.listAsOf).toMatch(/^2026-10-01/);
  });
  it('cites the document each status comes from: the board batch by title and link, else the county list by title (final review I2)', async () => {
    const map = await fetchAppealStatuses({ RunView: vi.fn().mockResolvedValue(ok(fx.rows)) } as unknown as RunView, 2026);
    expect(map.get('6001627|2025')!.document).toEqual({
      title: 'Marion County PTABOA Final Determinations - Preliminary Agreement Approvals - December 2025',
      url: 'https://us-east-1-indy.graphassets.com/ActDBC5rvRWeCZlNNnLrDz/cmjh8opw603nl07lk8r8qae73?dl=true' });
    expect(map.get('1067282|2025')!.document).toEqual({ title: 'Marion County: parcels appealed for January 1, 2025 (APRA response, received 2026-10-01)', url: null });
    expect(map.get('4025778|2025')!.document).toBeNull();
  });
  it('reads the board and list document fields', async () => {
    const runView = vi.fn().mockResolvedValue(ok(fx.rows));
    await fetchAppealStatuses({ RunView: runView } as unknown as RunView, 2026);
    expect(runView.mock.calls[0][0].Fields).toEqual(expect.arrayContaining(['BoardSourceTitle', 'BoardSourceURL', 'ListSourceTitle']));
  });
  it('throws on a failed or capped read: never "Not appealed" everywhere', async () => {
    await expect(fetchAppealStatuses({ RunView: vi.fn().mockResolvedValue({ Success: false, ErrorMessage: 'boom', Results: [] }) } as unknown as RunView, 2026)).rejects.toThrow(/boom/);
    const many = Array.from({ length: STATUS_MAX_ROWS }, () => fx.rows[0]);
    await expect(fetchAppealStatuses({ RunView: vi.fn().mockResolvedValue(ok(many)) } as unknown as RunView, 2026)).rejects.toThrow(/cap/);
  });
});

describe('statusLabel', () => {
  it('reads at a glance, with the change where there is one', () => {
    expect(statusLabel('reduced', -0.2837)).toBe('Reduced 28%');
    expect(statusLabel('open-reduction-entered', -0.3381)).toBe('Open, reduction entered (−34%)');
    expect(statusLabel('board-pending', -0.08)).toBe('Board recommendation pending (−8%)');
    expect(statusLabel('board-pending', 0)).toBe('Board recommendation pending');
    expect(statusLabel('at-ibtr', null)).toBe('At IBTR');
    expect(statusLabel('not-appealed', null)).toBe('Not appealed');
  });
  it('a withdrawal that followed a change made before the hearing says so (final review I1: relief granted before the hearing)', () => {
    expect(statusLabel('withdrawn', -0.4164)).toBe('Withdrawn after a reduction (−42%)');
    expect(statusLabel('withdrawn', 0.05)).toBe('Withdrawn after an increase (+5%)');
    expect(statusLabel('withdrawn', 0)).toBe('Withdrawn');
    expect(statusLabel('withdrawn', null)).toBe('Withdrawn');
  });
});

describe('rollUpStatus: one status per property', () => {
  const rollUp = (gis: string[], year: number) => rollUpStatus(gis, year, statusMap);
  let statusMap: Awaited<ReturnType<typeof fetchAppealStatuses>>;
  it('a multi-parcel property shows the most advanced status and how many of its parcels were appealed', async () => {
    statusMap = await fetchAppealStatuses({ RunView: vi.fn().mockResolvedValue(ok(fx.rows)) } as unknown as RunView, 2026);
    const r = rollUp(['1083256', '1084905', '1036404'], 2025);
    expect(r).toMatchObject({ code: 'open', appealedCount: 3, memberCount: 3, text: 'Open (3 of 3 parcels)' });
    const mixed = rollUp(['3011174', '1067282', '9999999'], 2025);
    expect(mixed).toMatchObject({ code: 'reduced', appealedCount: 2, memberCount: 3, text: 'Reduced 28% (2 of 3 parcels)' });
  });
  it('a parcel with no row, or only an exemption filing, is not appealed; the exemption shows as a tag', () => {
    expect(rollUp(['9999999'], 2025)).toMatchObject({ code: 'not-appealed', text: 'Not appealed', appealedCount: 0 });
    const ex = rollUp(['4025778'], 2025);
    expect(ex.code).toBe('not-appealed');
    expect(ex.exemptionFiled).toBe(true);   // 4025778 is in the fixture only for its exemption filing
  });
  it('the property and each member carry the document their status comes from', () => {
    const r = rollUp(['1067282', '6001627'], 2025);
    expect(r).toMatchObject({ code: 'reduced', text: 'Reduced 16% (2 of 2 parcels)' });   // 6001627: appealed at 727,100, determined 614,300
    expect(r.document).toEqual(statusMap.get('6001627|2025')!.document);
    expect(r.members.map((m) => m.document)).toEqual([statusMap.get('1067282|2025')!.document, statusMap.get('6001627|2025')!.document]);
    expect(rollUp(['9999999'], 2025).document).toBeNull();
  });
  it('the priority puts the most advanced status first', () => {
    expect(STATUS_PRIORITY.indexOf('at-ibtr')).toBeLessThan(STATUS_PRIORITY.indexOf('reduced'));
    expect(STATUS_PRIORITY.indexOf('reduced')).toBeLessThan(STATUS_PRIORITY.indexOf('open'));
    expect(STATUS_PRIORITY.at(-1)).toBe('not-appealed');
  });
});
