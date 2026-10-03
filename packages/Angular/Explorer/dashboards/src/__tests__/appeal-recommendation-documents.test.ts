import { describe, it, expect, vi } from 'vitest';
import type { RunView } from '@memberjunction/core';
import { fetchSubjectDocuments, PARCEL_SOURCE_DOCUMENTS_ENTITY, DOCUMENTS_MAX_ROWS } from '../AppealRecommendations/appeal-recommendation-documents';

const P1 = '5D82F9D8-C662-4D8D-B6C4-300FFA6F0B25';
const P2 = '02EDE335-666C-453B-8CF5-9C62039F9C05';
const ok = (Results: unknown[]) => ({ Success: true, Results });
const rows = [
  { ID: 'a', ParcelID: P1, Role: 'Record card', RoleYear: 2025, Title: 'PRC 2025', DocumentDate: '2025-03-01', SourceURL: 'https://example.test/prc25.pdf' },
  { ID: 'b', ParcelID: P1, Role: 'Form 115', RoleYear: 2025, Title: 'Form 115', DocumentDate: null, SourceURL: null },
  { ID: 'c', ParcelID: P2.toLowerCase(), Role: 'Record card', RoleYear: 2026, Title: 'PRC 2026', DocumentDate: '2026-03-01', SourceURL: 'https://example.test/prc26.pdf' },
];

describe('fetchSubjectDocuments', () => {
  it('reads every member parcel once, groups by role in a fixed order, newest first, keeps a missing link as null', async () => {
    const runView = vi.fn().mockResolvedValue(ok(rows));
    const groups = await fetchSubjectDocuments({ RunView: runView } as unknown as RunView, [P1, P2], new Map([[P1, '4900001'], [P2, '4900002']]));
    expect(groups.map((g) => g.role)).toEqual(['Record card', 'Form 115']);
    expect(groups[0].items.map((i) => [i.title, i.parcelNumber, i.year])).toEqual([['PRC 2026', '4900002', 2026], ['PRC 2025', '4900001', 2025]]);
    expect(groups[1].items[0].url).toBeNull();
    expect(runView.mock.calls[0][0]).toMatchObject({ EntityName: PARCEL_SOURCE_DOCUMENTS_ENTITY, MaxRows: DOCUMENTS_MAX_ROWS, ResultType: 'simple' });
    expect(runView.mock.calls[0][0].ExtraFilter).toBe(`ParcelID IN ('${P1}', '${P2}')`);
  });
  it('refuses an ID that is not a GUID (it is interpolated into a filter)', async () => {
    await expect(fetchSubjectDocuments({ RunView: vi.fn() } as unknown as RunView, ["x' OR 1=1 --"], new Map())).rejects.toThrow(/not a parcel ID/);
  });
  it('throws on a failed or capped read', async () => {
    await expect(fetchSubjectDocuments({ RunView: vi.fn().mockResolvedValue({ Success: false, ErrorMessage: 'boom', Results: [] }) } as unknown as RunView, [P1], new Map())).rejects.toThrow(/boom/);
    const many = Array.from({ length: DOCUMENTS_MAX_ROWS }, () => rows[0]);
    await expect(fetchSubjectDocuments({ RunView: vi.fn().mockResolvedValue(ok(many)) } as unknown as RunView, [P1], new Map())).rejects.toThrow(/cap/);
  });
  it('no parcels: no read, no groups', async () => {
    const runView = vi.fn();
    expect(await fetchSubjectDocuments({ RunView: runView } as unknown as RunView, [], new Map())).toEqual([]);
    expect(runView).not.toHaveBeenCalled();
  });
});
