import { describe, it, expect, vi } from 'vitest';
import { readFileSync } from 'node:fs';
import type { RunView } from '@memberjunction/core';
import {
  buildReasoning, buildTriageIndex, applyTriage, fetchParcelReasoning, fetchTriageIndex, reasoningRows, REASONING_MAX_ROWS, EMPTY_TRIAGE_FIELDS,
} from '../PropertySearch/appeal-reasoning';

type Row = Record<string, unknown>;
// Real rows (2026-10-02), read through the entities' base views: a Provisional group of two parcels (307 N Pennsylvania St
// and 152 E New York St), Appeal, Medium confidence, two supporting grounds and two contrary items.
const fx = JSON.parse(readFileSync(new URL('./fixtures/appeal-reasoning-provisional-pair.json', import.meta.url), 'utf8')) as {
  rec: Row; signals: Row[]; members: Row[]; parcels: Row[]; triage: Row; lines: Row[]; evidence: Row[];
};
const BIG = '37F56AC4-F8FF-4853-87D9-591888E0960C';
const SMALL = '02EDE335-666C-453B-8CF5-9C62039F9C05';

describe('buildReasoning', () => {
  const r = buildReasoning(SMALL.toLowerCase(), fx.rec, fx.signals, fx.members, fx.parcels, fx.triage, fx.lines);

  it('carries the property verdict and says which rule and run produced it', () => {
    expect(r).toMatchObject({ verdict: 'Appeal', confidenceTier: 'Medium', ruleVersion: 'signals-v2-2026-10-02', triageVersion: 'triage-v1-2026-10-02e',
      assessedValue: 60788107, groupingStatus: 'Provisional', memberCount: 2, unitOfComparison: '$/unit' });
    expect(r.generatedAt).toBe(String(fx.rec['GeneratedAt']));
  });

  it('lists all eleven signals in order S1..S11, each with its result in words and its share of the assessment', () => {
    expect(r.signals.map((s) => s.code)).toEqual(['S1', 'S2', 'S3', 'S4', 'S5', 'S6', 'S7', 'S8', 'S9', 'S10', 'S11']);
    expect(r.signals.find((s) => s.code === 'S3')).toMatchObject({ label: 'Comparable sales, unadjusted', result: 'Supports', indicatedValue: 38860948.43, shareOfAssessment: 0.6393 });
    expect(r.signals.find((s) => s.code === 'S7')).toMatchObject({ result: 'Supports', shareOfAssessment: 0.3142 });
    expect(r.signals.find((s) => s.code === 'S2')).toMatchObject({ result: 'Not available', reason: 'Fewer comparables than the rule needs' });
    expect(r.signals.find((s) => s.code === 'S9')).toMatchObject({ result: 'Not available', reason: 'No class threshold is set' });
    expect(r.signals.find((s) => s.code === 'S1')).toMatchObject({ result: 'Does not support' });
    // S6's indicated value is the prior-year value, not an indication of this year's value: no share is shown
    expect(r.signals.find((s) => s.code === 'S6')).toMatchObject({ shareOfAssessment: null });
    for (const s of r.signals) expect(s.note.length).toBeGreaterThan(0);
  });

  it('separates support from the weight against, strongest first, and keeps the totals', () => {
    expect(r.support.map((l) => [l.label, l.grade])).toEqual([['Board decisions on like property', 5], ['Comparable sales', 5]]);
    expect(r.against.map((l) => [l.label, l.grade])).toEqual([['Board last determined a value near the assessment', 1], ['Comparable assessments point above', 1]]);
    expect(r).toMatchObject({ strength: 10, strengthMax: 36, testedStrength: 10, againstScore: 2, againstLevel: 'light', boardSimilarCount: 18 });
  });

  it('shows the ask, and this parcel\'s share of it', () => {
    expect(r).toMatchObject({ askValue: 38860948.43, floorValue: 30394053.5, askBasis: 'lowest-supported', savingsAtAsk: 598414.08 });
    expect(r.askBasisText).toMatch(/second lowest/i);
    expect(r.thisParcel).toMatchObject({ share: 0.095747, assessedValue: 5820300, ask: 3720819.23, savingsAtAsk: 57296.35 });
    expect(r.members.map((m) => [m.address, m.isThisParcel])).toEqual([
      ['307 N PENNSYLVANIA ST, INDIANAPOLIS, 46204-0000', false], ['152 E NEW YORK ST, INDIANAPOLIS, 46204-0000', true]]);
  });

  it('keeps every factor of the economics, for the property and for this parcel', () => {
    expect(r.economics).toMatchObject({ taxAtIssue: 598414.08, achievedShare: 0.7728, likelihoodDecided: 0.7234, likelihoodSoFar: 0.205,
      expectedSavingsBase: 334539.51, expectedSavingsLow: 94803.15, issueBasis: 'ask', workableRank: 44, notWorkableReason: null });
    expect(r.economics!.thisParcelTaxAtIssue).toBeCloseTo(598414.08 * 0.095747, 2);
    expect(r.economics!.thisParcelExpectedBase).toBeCloseTo(334539.51 * 0.095747, 2);
  });

  it('flags what weakens the reading: a provisional group and a representative on record', () => {
    expect(r.flags.join(' | ')).toMatch(/provisional group of 2 parcels/i);
    expect(r.flags.join(' | ')).toMatch(/FAEGRE DRINKER BIDDLE & REATH LLP/);
  });

  it('a recommendation with no triage row still explains itself: no economics, no lines', () => {
    const bare = buildReasoning(BIG, fx.rec, fx.signals, fx.members, fx.parcels, null, []);
    expect(bare).toMatchObject({ verdict: 'Appeal', economics: null, support: [], against: [], strength: null });
    expect(bare.signals.length).toBe(11);
  });

  it('own sale at or above the assessment: the ask basis says why there is no ask', () => {
    const rec = { ...fx.rec, AskValue: null, FloorValue: null, AskBasis: 'own-sale-cap', EstSavingsAtAsk: null };
    expect(buildReasoning(BIG, rec, fx.signals, fx.members, fx.parcels, null, []).askBasisText).toMatch(/own sale at or above/i);
    expect(buildReasoning(BIG, { ...fx.rec, AskBasis: 'ask-floor' }, fx.signals, fx.members, fx.parcels, null, []).askBasisText).toMatch(/half the assessed value/i);
  });

  it('refuses rows that do not belong together', () => {
    expect(() => buildReasoning('FFFFFFFF-0000-0000-0000-000000000000', fx.rec, fx.signals, fx.members, fx.parcels, fx.triage, fx.lines)).toThrow(/not a member/);
    expect(() => buildReasoning(BIG, fx.rec, fx.signals.slice(0, 10), fx.members, fx.parcels, fx.triage, fx.lines)).toThrow(/11 signals/);
  });
});

describe('buildReasoning -- the evidence each signal read', () => {
  const docs = [{ ID: 'DOC-1', SourceURL: 'https://example.test/doc-1.pdf' }];
  const evidence = fx.evidence.map((e) => (e['SignalCode'] === 'S3' && e['SortOrder'] === 1 ? { ...e, SourceDocumentID: 'doc-1' } : e));
  const r = buildReasoning(SMALL, fx.rec, fx.signals, fx.members, fx.parcels, fx.triage, fx.lines, evidence, docs);
  const sig = (c: string) => r.signals.find((s) => s.code === c)!;

  it('attaches each signal\'s evidence in its stored order: comparable assessments, sales, the closest board decisions, the own determination', () => {
    expect(sig('S1').evidence.length).toBe(10);
    expect(sig('S1').evidence[0]).toMatchObject({ kind: 'assessment-comp', label: '227 W MICHIGAN ST, INDIANAPOLIS, 46204-0000', amount: 59799861, denominator: 336, perUnit: 177975.78, unit: '$/unit' });
    expect(sig('S3').evidence.map((e) => e.sortOrder)).toEqual([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
    expect(sig('S7').evidence.length).toBe(15);
    expect(sig('S11').evidence[0]).toMatchObject({ kind: 'own-determination' });
    expect(sig('S2').evidence).toEqual([]);   // S2 could not be read (NA): it has no evidence
  });

  it('says when only part of what the signal counted is listed', () => {
    // S7 counted the whole pool; only the 15 closest decisions are stored
    expect(sig('S7').evidenceCount).toBeGreaterThan(15);
    expect(sig('S7').evidenceShownNote).toMatch(/^15 of \d+ board decisions shown: the closest in size and vintage first\.$/);
    expect(sig('S1').evidenceShownNote).toBeNull();
  });

  it('links an item to its source document when one is on file, matching the ID whatever its letter case', () => {
    expect(sig('S3').evidence[0].sourceUrl).toBe('https://example.test/doc-1.pdf');
    expect(sig('S3').evidence[1].sourceUrl).toBeNull();
  });

  it('marks sale evidence as confidential, and no other kind', () => {
    expect(sig('S3').evidenceCaution).toMatch(/IC 6-1\.1-35-9/);
    expect(sig('S1').evidenceCaution).toBeNull();
  });

  it('each board decision carries the bases its agenda note states, in core\'s words, and the note itself', () => {
    const d = sig('S7').evidence;
    expect(d[0].bases).toEqual([{ code: 'INCOME', label: 'Income' }]);
    expect(d[0].basisText).toMatch(/^Based on a capitalized value derived from income and expenses/);
    expect(d[11].bases.map((x) => x.code)).toEqual(['OWN_SALE']);
    expect(sig('S1').evidence[0].bases).toEqual([]);           // only board decisions carry a basis
    expect(sig('S1').evidence[0].basisText).toBeNull();
  });

  it('what has worked: the bases among the listed board reductions, most used first, each with where the tool holds that evidence', () => {
    expect(r.whatHasWorked).toEqual({
      decisions: 15, withNote: 15, noneStated: 0,
      bases: [
        { code: 'INCOME', label: 'Income', count: 11, where: 'ask the owner for rent rolls and operating statements', signals: [] },
        { code: 'OWN_SALE', label: "The property's own sale", count: 2, where: 'S10 shows the own sale', signals: ['S10'] },
        { code: 'RECORD', label: 'A record correction', count: 2, where: 'check the card: size, effective age, grade, use, completion, demolished items', signals: [] },
      ],
    });
  });

  it('what has worked is absent when no board decision is listed', () => {
    const noS7 = buildReasoning(SMALL, fx.rec, fx.signals, fx.members, fx.parcels, fx.triage, fx.lines, fx.evidence.filter((e) => e['SignalCode'] !== 'S7'));
    expect(noS7.whatHasWorked).toBeNull();
  });

  it('with no evidence rows at all (an older build) every signal still explains itself by its note', () => {
    const bare = buildReasoning(SMALL, fx.rec, fx.signals, fx.members, fx.parcels, fx.triage, fx.lines);
    expect(bare.signals.every((s) => s.evidence.length === 0 && s.evidenceShownNote === null)).toBe(true);
  });
});

describe('buildTriageIndex and the work order', () => {
  const rec = (id: string, verdict: string, tier: string | null, savings: number | null) => ({ ID: id, Verdict: verdict, ConfidenceTier: tier, EstSavingsAtAsk: savings });
  const mem = (recId: string, parcelId: string, share: number) => ({ AppealRecommendationID: recId, ParcelID: parcelId, AllocationShare: share });
  const tri = (recId: string, o: Row = {}) => ({ AppealRecommendationID: recId, StrengthScore: 10, StrengthMax: 36, AgainstLevel: 'light', LikelihoodDecided: 0.7, LikelihoodSoFar: 0.2,
    TaxAtIssue: 1000, ExpectedSavingsBase: 600, NotWorkableReason: null, ...o });
  const recs = [rec('R1', 'Appeal', 'Medium', 900000), rec('R2', 'Appeal', 'High', 1000), rec('R3', 'Consider', 'Low', 5000000), rec('R4', 'No', 'Low', null),
    rec('R5', 'Appeal', 'High', 2000), rec('R6', 'Appeal', 'High', 9000000)];
  const members = [mem('R1', 'p1a', 0.75), mem('R1', 'p1b', 0.25), mem('R2', 'P2', 1), mem('R3', 'P3', 1), mem('R4', 'P4', 1), mem('R5', 'P5', 1), mem('R6', 'P6', 1)];
  const triage = [tri('R1'), tri('R2'), tri('R3'), tri('R4', { TaxAtIssue: null, ExpectedSavingsBase: null }), tri('R5'), tri('R6', { NotWorkableReason: 'exempt' })];
  const idx = buildTriageIndex(recs, members, triage);

  it('orders the work list by Appeal first, then confidence tier, then savings at the ask; Consider follows; No and not-workable have no place', () => {
    const order = (p: string) => idx.get(p)!.TriageWorkOrder;
    expect([order('P5'), order('P2'), order('P1A'), order('P3')]).toEqual([1, 2, 3, 4]);
    expect(order('P4')).toBeNull();
    expect(order('P6')).toBeNull();
    expect(idx.get('P6')!.TriageNotWorkable).toBe('exempt');
  });

  it('every member parcel carries its property\'s place and strength, and its own share of the dollars', () => {
    expect(idx.get('P1A')).toMatchObject({ TriageWorkOrder: 3, TriageStrength: 10, TriageAgainst: 'light', TriageLikelihood: 0.7, TriageTaxAtIssue: 750, TriageExpectedSavings: 450, TriageMemberCount: 2 });
    expect(idx.get('P1B')).toMatchObject({ TriageWorkOrder: 3, TriageTaxAtIssue: 250, TriageExpectedSavings: 150, TriageMemberCount: 2 });
  });

  it('applyTriage matches on the parcel ID whatever its letter case and leaves an uncovered parcel honestly empty', () => {
    const rows = applyTriage([{ ParcelID: 'p2' }, { ParcelID: 'nowhere' }], idx);
    expect(rows[0]).toMatchObject({ TriageWorkOrder: 2, TriageStrength: 10 });
    expect(rows[1]).toMatchObject(EMPTY_TRIAGE_FIELDS);
  });

  it('a recommendation with no triage row is still placed in the work order, with empty triage figures', () => {
    const i2 = buildTriageIndex([rec('R1', 'Appeal', 'High', 10)], [mem('R1', 'P1', 1)], []);
    expect(i2.get('P1')).toMatchObject({ TriageWorkOrder: 1, TriageStrength: null, TriageTaxAtIssue: null });
  });
});

describe('fetchers', () => {
  const ok = (rows: Row[]) => ({ Success: true, Results: rows });
  it('reasoningRows throws on a failed query and on a result at its cap', () => {
    expect(() => reasoningRows('Appeal Triages', { Success: false, ErrorMessage: 'boom' }, 5)).toThrow(/Appeal Triages query failed: boom/);
    expect(() => reasoningRows('Appeal Triages', ok([{}, {}]), 2)).toThrow(/at or over its MaxRows cap \(2\)/);
  });

  it('fetchParcelReasoning: null when the parcel has no current recommendation; every query names MaxRows and the simple result type', async () => {
    const runViews = vi.fn().mockResolvedValueOnce([ok([])]);
    const rv = { RunViews: runViews } as unknown as RunView;
    expect(await fetchParcelReasoning(rv, BIG)).toBeNull();
    for (const p of runViews.mock.calls[0][0]) { expect(p.MaxRows).toBeGreaterThan(0); expect(p.ResultType).toBe('simple'); }
    expect(runViews.mock.calls[0][0][0].ExtraFilter).toContain('IsCurrent = 1');
  });

  it('fetchParcelReasoning: two round trips, then the view model', async () => {
    const runViews = vi.fn()
      .mockResolvedValueOnce([ok([{ AppealRecommendationID: fx.rec['ID'] }])])
      .mockResolvedValueOnce([ok([fx.rec]), ok(fx.signals), ok(fx.members), ok(fx.parcels), ok([fx.triage]), ok(fx.lines), ok(fx.evidence), ok([])]);
    const r = await fetchParcelReasoning({ RunViews: runViews } as unknown as RunView, BIG);
    expect(r).toMatchObject({ verdict: 'Appeal', strength: 10 });
    expect(r!.signals.find((s) => s.code === 'S1')!.evidence.length).toBe(10);
    expect(runViews.mock.calls[1][0].length).toBe(8);
    expect(runViews.mock.calls[1][0][6].Fields).toEqual(expect.arrayContaining(['BasisCodes', 'BasisText']));
    expect(runViews).toHaveBeenCalledTimes(2);
    for (const p of runViews.mock.calls[1][0]) { expect(p.MaxRows).toBeGreaterThan(0); expect(p.ResultType).toBe('simple'); }
  });

  it('fetchParcelReasoning with a recommendation ID reads that recommendation only, not any current one of the parcel (final review M6)', async () => {
    const runViews = vi.fn().mockResolvedValueOnce([ok([])]);
    await fetchParcelReasoning({ RunViews: runViews } as unknown as RunView, BIG, String(fx.rec['ID']));
    expect(runViews.mock.calls[0][0][0].ExtraFilter).toContain(`AppealRecommendationID = '${String(fx.rec['ID'])}'`);
    await expect(fetchParcelReasoning({ RunViews: runViews } as unknown as RunView, BIG, "x' OR 1=1 --")).rejects.toThrow(/not a recommendation ID/);
  });

  it('fetchParcelReasoning refuses a parcel ID that is not a GUID (it is interpolated into a filter)', async () => {
    await expect(fetchParcelReasoning({ RunViews: vi.fn() } as unknown as RunView, "x' OR 1=1 --")).rejects.toThrow(/not a parcel ID/);
  });

  it('fetchTriageIndex: one batch of three queries scoped to the year\'s current recommendations', async () => {
    const runViews = vi.fn().mockResolvedValueOnce([ok([{ ID: 'R1', Verdict: 'Appeal', ConfidenceTier: 'High', EstSavingsAtAsk: 5 }]), ok([{ AppealRecommendationID: 'R1', ParcelID: 'P1', AllocationShare: 1 }]), ok([])]);
    const idx = await fetchTriageIndex({ RunViews: runViews } as unknown as RunView, 2026);
    expect(idx.get('P1')).toMatchObject({ TriageWorkOrder: 1 });
    const params = runViews.mock.calls[0][0];
    expect(params.length).toBe(3);
    expect(params[0].ExtraFilter).toBe('IsCurrent = 1 AND AssessmentYear = 2026');
    expect(params.map((p: { MaxRows: number }) => p.MaxRows)).toEqual([REASONING_MAX_ROWS.indexRecommendations, REASONING_MAX_ROWS.indexMembers, REASONING_MAX_ROWS.indexTriage]);
  });

  it('fetchTriageIndex with no year covers every current recommendation', async () => {
    const runViews = vi.fn().mockResolvedValueOnce([ok([]), ok([]), ok([])]);
    await fetchTriageIndex({ RunViews: runViews } as unknown as RunView);
    expect(runViews.mock.calls[0][0][0].ExtraFilter).toBe('IsCurrent = 1');
  });
});
