import { describe, it, expect, vi } from 'vitest';
import { readFileSync } from 'node:fs';
import type { RunView, IMetadataProvider } from '@memberjunction/core';
import type { indianataxvwAppealRecommendationListEntityType } from 'mj_generatedentities';
import {
  toListRow, applyFilters, RECOMMENDATION_ORDER, workOrderSort, totals, fetchRecommendationList, saveNote, exportRow,
  RECOMMENDATION_LABEL, LIST_MAX_ROWS, DEFAULT_FILTERS, APPEAL_RECOMMENDATION_LIST_ENTITY,
  progress, nextRow, saveDecision, bulkDecision, DECISION_REASONS,
} from '../AppealRecommendations/appeal-recommendation-list';

type ViewRow = indianataxvwAppealRecommendationListEntityType;
// One real row per case, read from indiana_tax.vwAppealRecommendationList on 2026-10-02 (see the fixture's `case` field).
const fx = JSON.parse(readFileSync(`${process.cwd()}/src/__tests__/fixtures/appeal-recommendation-list-rows.json`, 'utf8')) as { rows: Array<ViewRow & { case: string }> };
const byCase = (c: string) => fx.rows.find((r) => r.case.startsWith(c))!;
const rows = fx.rows.map(toListRow);
const row = (c: string) => toListRow(byCase(c));

describe('toListRow', () => {
  it('says Yes, Maybe, No or Not read for the rule\'s verdicts', () => {
    expect(RECOMMENDATION_LABEL).toEqual({ Appeal: 'Yes', Consider: 'Maybe', No: 'No', 'not-available': 'Not read' });
    expect(row('standalone').recommendation).toBe('Yes');
    expect(row('verdict No').recommendation).toBe('No');
    expect(toListRow({ ...byCase('verdict No'), Verdict: 'not-available', NotAvailableReason: 'no-denominator' }).recommendation).toBe('Not read');
  });

  it('a single parcel shows its own names and number, with nothing added', () => {
    const r = row('standalone');
    expect(r).toMatchObject({ taxpayerText: 'MARKET TOWER PROPERTY LLC', entityText: 'Square Deal Investments', parcelText: r.parcelNumber, workOrder: 1, unitLabel: 'SF' });
    expect(r.avPerUnit).toBe(150.23);
  });

  it('a group with several owners shows the lead parcel\'s names and how many others, and lists every parcel', () => {
    const r = row('provisional group');
    expect(r.memberCount).toBe(3);
    expect(r.taxpayerText).toBe('MSJP CAPITAL LLC + 1 other owner');
    expect(r.entityText).toBe('Magna Properties Inc. + 1 other');
    expect(r.parcelText).toBe(`${r.parcelNumber} + 2 more`);
    expect(r.allParcelNumbers.split('; ').length).toBe(3);
    expect(r.unitLabel).toBe('units');
  });

  it('lists every member with its own owner and parent owner, in parcel order (final review I4)', () => {
    const r = row('provisional group');
    expect(r.members.map((m) => m.owner)).toEqual(['MSJP CAPITAL LLC', 'BRIGGS FLATS LLC', 'MSJP CAPITAL LLC']);
    expect(r.members.map((m) => m.entity)).toEqual(['Magna Properties Inc.', 'MSJP CAPITAL LLC', 'MSJP CAPITAL LLC']);
    expect(r.members.map((m) => m.parcelNumber)).toEqual(r.allParcelNumbers.split('; '));
  });

  it('says when a note was written for a different set of parcels (final review I3)', () => {
    const base = byCase('provisional group');
    expect(toListRow({ ...base, NoteID: 'N1', Note: 'x', NoteMemberParcels: '491112223011000101' }).noteMembersChanged).toBe(true);
    expect(toListRow({ ...base, NoteID: 'N1', Note: 'x', NoteMemberParcels: base.AllParcelNumbers }).noteMembersChanged).toBe(false);
    expect(row('provisional group').noteMembersChanged).toBe(false);
  });

  it('a confirmed property carries its name; others have none', () => {
    expect(row('confirmed').propertyName).toBe('1 N ILLINOIS ST, INDIANAPOLIS, 46204-0000');
    expect(row('standalone').propertyName).toBeNull();
  });

  it('no denominator: the size and the AV per unit are blank, never zero', () => {
    const r = row('no denominator');
    expect(r.avPerUnit).toBeNull();
    expect(r.denominatorText).toBe('—');
  });
});

describe('applyFilters, workOrderSort, totals', () => {
  it('opens on Yes and Maybe', () => {
    expect([...DEFAULT_FILTERS.recommendations].sort()).toEqual(['Maybe', 'Yes']);
    expect(applyFilters(rows, DEFAULT_FILTERS).every((r) => r.recommendation === 'Yes' || r.recommendation === 'Maybe')).toBe(true);
  });

  it('text search reads taxpayer, entity, property name, every parcel number and the address, ignoring case', () => {
    const f = { ...DEFAULT_FILTERS, recommendations: new Set(['Yes', 'Maybe', 'No', 'Not read']) };
    expect(applyFilters(rows, { ...f, text: 'magna' }).map((r) => r.id)).toEqual([byCase('provisional group').ID]);
    const second = row('provisional group').allParcelNumbers.split('; ')[1];
    expect(applyFilters(rows, { ...f, text: second }).map((r) => r.id)).toEqual([byCase('provisional group').ID]);
    expect(applyFilters(rows, { ...f, hasNote: true })).toEqual([]);
  });

  it('sorts the work order first; subjects outside it (exempt, No) follow, largest AV first', () => {
    const ids = workOrderSort(rows).map((r) => r.id);
    const inOrder = rows.filter((r) => r.workOrder != null).sort((a, b) => a.workOrder! - b.workOrder!).map((r) => r.id);
    expect(ids.slice(0, inOrder.length)).toEqual(inOrder);
    const rest = workOrderSort(rows).slice(inOrder.length);
    expect(rest.map((r) => r.currentAV)).toEqual([...rest.map((r) => r.currentAV)].sort((a, b) => (b ?? 0) - (a ?? 0)));
  });

  it('totals the rows shown', () => {
    const t = totals(rows);
    expect(t.count).toBe(6);
    expect(t.currentAV).toBe(fx.rows.reduce((s, r) => s + Number(r.CurrentAV), 0));
  });
});

describe('the Appeal Rec Note on a row (part 3)', () => {
  it('toListRow reads the note columns at the end of the view', () => {
    const r = toListRow({ ...byCase('standalone'), RecNoteID: 'N1', RecNoteText: 'Yes — fixture note.', RecNoteOrigin: 'template', RecNoteFactsChangedSinceEdit: true } as ViewRow);
    expect(r.recNote).toEqual({ id: 'N1', text: 'Yes — fixture note.', origin: 'template', factsChanged: true });
    expect(toListRow({ ...byCase('standalone'), RecNoteID: null, RecNoteText: null, RecNoteOrigin: null, RecNoteFactsChangedSinceEdit: null } as ViewRow).recNote)
      .toEqual({ id: null, text: null, origin: null, factsChanged: false });
  });
  it('exports the note and its origin', () => {
    const e = exportRow({ ...row('standalone'), recNote: { id: 'N1', text: 'Yes — fixture note.', origin: 'edited', factsChanged: false } });
    expect(e['Appeal Rec Note']).toBe('Yes — fixture note.'); expect(e['Note Origin']).toBe('edited');
  });
  it('the facts-changed filter keeps only edited notes whose facts changed', () => {
    const all4 = { ...DEFAULT_FILTERS, recommendations: new Set(['Yes', 'Maybe', 'No', 'Not read']) };
    const flagged = { ...rows[0], recNote: { id: 'N', text: 'x', origin: 'edited' as const, factsChanged: true } };
    const list = [flagged, ...rows.slice(1)];
    expect(applyFilters(list, { ...all4, factsChanged: true }).map((r) => r.id)).toEqual([flagged.id]);
  });
});

describe('Exempt is its own Auto Rec value (2026-10-04: 103 exempt subjects read Yes, Maybe or No)', () => {
  it('an exempt subject reads Exempt whatever its stored verdict, and sorts after No', () => {
    const r = toListRow({ ...byCase('standalone'), Exempt: true, Verdict: 'Appeal' } as ViewRow);
    expect(r.recommendation).toBe('Exempt');
    expect(RECOMMENDATION_ORDER).toEqual(['Yes', 'Maybe', 'No', 'Exempt', 'Not read']);
  });
  it('a Rep Rec on an exempt subject differs from the Auto Rec', () => {
    const r = toListRow({ ...byCase('standalone'), Exempt: true, Verdict: 'Appeal', Decision: 'Yes', DecisionDiffers: false } as ViewRow);
    expect(r.decisionDiffers).toBe(true);
  });
  it('the default view leaves exempt subjects out (Yes and Maybe only)', () => {
    const ex = toListRow({ ...byCase('standalone'), Exempt: true, Verdict: 'Appeal' } as ViewRow);
    expect(applyFilters([ex], DEFAULT_FILTERS)).toEqual([]);
  });
});

describe('exportRow', () => {
  it('writes every parcel number and the full note, as plain values', () => {
    const e = exportRow({ ...row('provisional group'), note: 'Call the owner about vacancy.' });
    expect(e['Parcels']).toBe(row('provisional group').allParcelNumbers);
    expect(e['Auto Rec']).toBe('Yes');
    expect(e['Rep Notes']).toBe('Call the owner about vacancy.');
    expect(e['All Owners']).toBe('MSJP CAPITAL LLC; BRIGGS FLATS LLC; MSJP CAPITAL LLC');
    expect(e['All Entities']).toBe('Magna Properties Inc.; MSJP CAPITAL LLC; MSJP CAPITAL LLC');
  });

  it('cites the document the prior-year status comes from, by title and link (part 2, final review I2)', () => {
    const document = { title: 'Marion County PTABOA Final Determinations - Approved Withdrawls - June 2026', url: 'https://us-east-1-indy.graphassets.com/ActDBC5rvRWeCZlNNnLrDz/cmr12ipjr0sy207llsvzjnafy' };
    const priorAppeal = { code: 'withdrawn' as const, text: 'Withdrawn after a reduction (−42%)', changePct: -0.4164, source: 'Board record', listAsOf: null,
      listDisagrees: false, exemptionFiled: false, appealedCount: 1, memberCount: 1, document, members: [] };
    const e = exportRow({ ...row('standalone'), priorAppeal });
    expect(e['2025 Appeal Document']).toBe(document.title);
    expect(e['2025 Appeal Document Link']).toBe(document.url);
    expect(exportRow(row('standalone'))['2025 Appeal Document']).toBeNull();
  });

  it('names the years in the value headers (final review I2)', () => {
    const e = exportRow(row('standalone'));
    expect(e['2026 AV']).toBe(row('standalone').currentAV);
    expect(e['2025 AV (as determined)']).toBe(row('standalone').priorAV);
    expect(Object.keys(e).some((k) => k === 'AV')).toBe(false);
  });
});

describe('fetchRecommendationList', () => {
  const ok = (Results: unknown[]) => ({ Success: true, Results });
  it('finds the latest year first, then reads only that year, simple rows with MaxRows (final review I2)', async () => {
    const runView = vi.fn().mockResolvedValueOnce(ok([{ AssessmentYear: 2026 }])).mockResolvedValueOnce(ok(fx.rows));
    const r = await fetchRecommendationList({ RunView: runView } as unknown as RunView);
    expect(r.year).toBe(2026);
    expect(r.rows.length).toBe(6);
    expect(runView.mock.calls[0][0]).toMatchObject({ EntityName: APPEAL_RECOMMENDATION_LIST_ENTITY, OrderBy: 'AssessmentYear DESC', MaxRows: 1, ResultType: 'simple' });
    expect(runView.mock.calls[1][0]).toMatchObject({ EntityName: APPEAL_RECOMMENDATION_LIST_ENTITY, ExtraFilter: 'AssessmentYear = 2026', ResultType: 'simple', MaxRows: LIST_MAX_ROWS });
  });
  it('a named year is read directly; an empty list says so with a null year', async () => {
    const one = vi.fn().mockResolvedValue(ok(fx.rows));
    await fetchRecommendationList({ RunView: one } as unknown as RunView, 2026);
    expect(one).toHaveBeenCalledTimes(1);
    expect(one.mock.calls[0][0].ExtraFilter).toBe('AssessmentYear = 2026');
    const none = vi.fn().mockResolvedValue(ok([]));
    expect(await fetchRecommendationList({ RunView: none } as unknown as RunView)).toEqual({ year: null, rows: [] });
  });
  it('throws on a failed read and on a read at its cap, never a short list', async () => {
    await expect(fetchRecommendationList({ RunView: vi.fn().mockResolvedValue({ Success: false, ErrorMessage: 'boom', Results: [] }) } as unknown as RunView)).rejects.toThrow(/boom/);
    const many = Array.from({ length: LIST_MAX_ROWS }, () => fx.rows[0]);
    await expect(fetchRecommendationList({ RunView: vi.fn().mockResolvedValue(ok(many)) } as unknown as RunView, 2026)).rejects.toThrow(/cap/);
  });
});

describe('saveNote', () => {
  function provider(saveResult = true) {
    const entity = { NewRecord: vi.fn(), Load: vi.fn().mockResolvedValue(true), Save: vi.fn().mockResolvedValue(saveResult), Delete: vi.fn().mockResolvedValue(true),
      ID: 'NOTE-1', SubjectKind: '', ParcelID: null as string | null, PropertyID: null as string | null, AssessmentYear: 0, Note: '', MemberParcelIDs: null as string | null,
      LatestResult: { CompleteMessage: 'denied' } };
    const existing: Array<{ ID: string }> = [];
    const p = { GetEntityObject: vi.fn().mockResolvedValue(entity), CurrentUser: { ID: 'U' },
      RunView: vi.fn().mockImplementation(async () => ({ Success: true, Results: existing })),
      RunViews: vi.fn().mockImplementation(async (ps: unknown[]) => ps.map(() => ({ Success: true, Results: existing }))) } as unknown as IMetadataProvider;
    return { p, entity, existing };
  }
  it('creates a note keyed like the loader keys the subject: the lead parcel for a parcel or group', async () => {
    const { p, entity } = provider();
    const r = row('provisional group');
    const saved = await saveNote(p, r, '  Call the owner.  ');
    expect(entity.NewRecord).toHaveBeenCalled();
    expect(entity).toMatchObject({ SubjectKind: 'Parcel', ParcelID: r.subjectParcelId, PropertyID: null, AssessmentYear: 2026, Note: 'Call the owner.' });
    expect(entity.MemberParcelIDs).toBeTruthy();
    expect(saved).toEqual({ noteId: 'NOTE-1', note: 'Call the owner.' });
  });
  it('keys a confirmed property by the property', async () => {
    const { p, entity } = provider();
    await saveNote(p, row('confirmed'), 'Hotel: get the P&L.');
    expect(entity).toMatchObject({ SubjectKind: 'Property', PropertyID: row('confirmed').propertyId, ParcelID: null });
  });
  it('edits an existing note in place, and deletes it when emptied', async () => {
    const { p, entity } = provider();
    const withNote = { ...row('standalone'), noteId: 'NOTE-1', note: 'old' };
    await saveNote(p, withNote, 'new');
    expect(entity.Load).toHaveBeenCalledWith('NOTE-1');
    expect(entity.Note).toBe('new');
    expect(entity.MemberParcelIDs).toBe(withNote.allParcelNumbers);   // refreshed on every save (final review I3)
    expect(await saveNote(p, withNote, '   ')).toEqual({ noteId: null, note: null });
    expect(entity.Delete).toHaveBeenCalled();
  });
  it('a failed save throws with the server\'s message', async () => {
    const { p } = provider(false);
    await expect(saveNote(p, row('standalone'), 'x')).rejects.toThrow(/denied/);
  });
});

describe('the Rep Rec (plan 2026-10-03, revisions 1 and 2)', () => {
  const all4 = { ...DEFAULT_FILTERS, recommendations: new Set(['Yes', 'Maybe', 'No', 'Not read']) };
  it('reads the Rep Rec and says when it differs from the Auto Rec or the Auto Rec changed since', () => {
    const base = byCase('standalone');
    expect(toListRow({ ...base, DecisionID: 'D1', Decision: 'No', DecisionRuleVerdict: 'Appeal', DecisionDiffers: true, DecisionRuleChanged: false, DecidedBy: 'A. Benson' }))
      .toMatchObject({ decision: 'No', decisionDiffers: true, decisionRuleChanged: false, decidedBy: 'A. Benson' });
    expect(row('standalone').decision).toBeNull();
  });
  it('filters: undecided, Rep Rec differs, Auto Rec changed, type disagrees', () => {
    const decided = { ...row('standalone'), decision: 'No' as const, decisionDiffers: true };
    const disagree = { ...row('confirmed'), typeDisagrees: true };
    const list = [decided, disagree, ...rows.slice(2)];
    expect(applyFilters(list, { ...all4, undecided: true }).map((r) => r.id)).not.toContain(decided.id);
    expect(applyFilters(list, { ...all4, differs: true }).map((r) => r.id)).toEqual([decided.id]);
    expect(applyFilters(list, { ...all4, typeDisagrees: true }).map((r) => r.id)).toEqual([disagree.id]);
  });
  it('progress counts the decided rows given', () => {
    expect(progress([{ ...rows[0], decision: 'Yes' }, rows[1]])).toEqual({ decided: 1, total: 2 });
  });
  it('the next row follows the list given and never wraps', () => {
    expect(nextRow(rows, rows[0].id)!.id).toBe(rows[1].id);
    expect(nextRow(rows, rows[rows.length - 1].id)).toBeNull();
    expect(nextRow(rows, 'not-in-list')).toBeNull();
  });
  it('the Card link is the county record card from the lead GIS number; every member has its own', () => {
    const r = row('provisional group');
    expect(r.cardUrl).toMatch(/^https?:\/\/.+1083256/);
    expect(r.members.map((m) => m.cardUrl).every((u) => u === null || /^https?:\/\//.test(u))).toBe(true);
    expect(r.members.filter((m) => m.cardUrl).length).toBe(3);
  });
  it('carries the lead parcel\'s county number for the Card link (the county address no longer opens from a link)', () => {
    const r = row('provisional group');
    expect(r.cardGis).toBe('1083256');
    expect(r.members.filter((m) => m.gis).length).toBe(3);
  });
  it('name, type and secondary type: CoStar first, else the class code, with the source', () => {
    expect(row('standalone')).toMatchObject({ displayName: 'Market Tower', displayType: 'Office', typeSource: 'CoStar', subClass: 'COM OFF O/147 - ELEVATOR-449' });
    expect(row('confirmed')).toMatchObject({ displayType: 'Hospitality', displaySecondaryType: 'Hotel', typeSource: 'Class code' });
  });
  it('says where the property name comes from: confirmed, CoStar, or none (final review I5)', () => {
    expect(row('standalone')).toMatchObject({ displayName: 'Market Tower', nameSource: 'CoStar' });
    expect(row('confirmed').nameSource).toBe('Confirmed');
    expect(row('exempt').nameSource).toBeNull();
    expect(exportRow(row('standalone'))['Property Name Source']).toBe('CoStar');
  });

  it('lists nine reasons covering both directions', () => {
    expect(DECISION_REASONS.map((r) => r.code)).toEqual(['owner-information', 'condition-or-vacancy', 'recent-sale', 'value-already-agreed', 'data-error',
      'evidence-stronger-than-rule', 'evidence-weaker-than-rule', 'client-relationship', 'other']);
  });
});

describe('the prior-year appeal filter (part 2)', () => {
  const all4 = { ...DEFAULT_FILTERS, recommendations: new Set(['Yes', 'Maybe', 'No', 'Not read']) };
  const st = (code: 'open' | 'not-appealed') => ({ code, text: code, changePct: null, source: null, listAsOf: null, listDisagrees: false, exemptionFiled: false, appealedCount: code === 'open' ? 1 : 0, memberCount: 1, document: null, members: [] });
  it('appealed / not appealed; a property whose status could not be read is in neither', () => {
    const list = [{ ...rows[0], priorAppeal: st('open') }, { ...rows[1], priorAppeal: st('not-appealed') }, { ...rows[2], priorAppeal: null }];
    expect(applyFilters(list, { ...all4, priorAppeal: 'appealed' }).map((r) => r.id)).toEqual([rows[0].id]);
    expect(applyFilters(list, { ...all4, priorAppeal: 'not-appealed' }).map((r) => r.id)).toEqual([rows[1].id]);
    expect(applyFilters(list, { ...all4, priorAppeal: 'any' })).toHaveLength(3);
  });
  it('every member carries its GIS number, so statuses can be matched', () => {
    expect(row('provisional group').members.map((m) => m.gis)).toEqual(['1083256', '1084905', '1036404']);
  });
});

describe('saveDecision and bulkDecision', () => {
  function provider(saveResult = true) {
    const entity = { NewRecord: vi.fn(), Load: vi.fn().mockResolvedValue(true), Save: vi.fn().mockResolvedValue(saveResult), Delete: vi.fn().mockResolvedValue(true),
      ID: 'DEC-1', SubjectKind: '', ParcelID: null as string | null, PropertyID: null as string | null, AssessmentYear: 0, Decision: '', ReasonCode: null as string | null,
      RuleVerdictAtDecision: '', RuleVersionAtDecision: '', DecidedByUserID: null as string | null, LatestResult: { CompleteMessage: 'denied' } };
    const existing: Array<{ ID: string }> = [];
    const p = { GetEntityObject: vi.fn().mockResolvedValue(entity), CurrentUser: { ID: 'USER-1' },
      RunView: vi.fn().mockImplementation(async () => ({ Success: true, Results: existing })),
      RunViews: vi.fn().mockImplementation(async (ps: unknown[]) => ps.map(() => ({ Success: true, Results: existing }))) } as unknown as IMetadataProvider;
    return { p, entity, existing };
  }
  it('keys the Rep Rec like the loader keys the subject, records the Auto Rec it was made against and who made it', async () => {
    const { p, entity } = provider();
    const r = row('provisional group');
    expect(await saveDecision(p, r, 'No', 'recent-sale')).toEqual({ decisionId: 'DEC-1', decision: 'No', previous: null });
    expect(entity).toMatchObject({ SubjectKind: 'Parcel', ParcelID: r.subjectParcelId, PropertyID: null, AssessmentYear: 2026, Decision: 'No',
      ReasonCode: 'recent-sale', RuleVerdictAtDecision: 'Appeal', RuleVersionAtDecision: r.ruleVersion, DecidedByUserID: 'USER-1' });
  });
  it('a second rep on the same subject updates the existing row instead of colliding (revision 1, B5)', async () => {
    const { p, entity, existing } = provider();
    existing.push({ ID: 'DEC-OTHER' });
    await saveDecision(p, row('standalone'), 'Yes', null);
    expect(entity.Load).toHaveBeenCalledWith('DEC-OTHER');
    expect(entity.NewRecord).not.toHaveBeenCalled();
  });
  it('saveDecision reports the call it replaced, so undo restores it instead of deleting another rep\'s row (final review I4)', async () => {
    const { p, entity, existing } = provider();
    existing.push({ ID: 'DEC-OTHER' });
    entity.Load.mockImplementation(async () => { entity.Decision = 'Yes'; entity.ReasonCode = null; return true; });
    const r = await saveDecision(p, row('standalone'), 'No', 'recent-sale');
    expect(r.previous).toEqual({ decision: 'Yes', reason: null });
    const fresh = provider();
    expect((await saveDecision(fresh.p, row('standalone'), 'Yes', null)).previous).toBeNull();
  });
  it('bulk without overwrite skips a subject another rep has decided since the list was loaded (final review I4)', async () => {
    const { p, existing } = provider();
    existing.push({ ID: 'DEC-OTHER' });
    expect(await bulkDecision(p, [rows[1], rows[2]], 'No', false)).toMatchObject({ saved: 0, skipped: 2 });
  });
  it('bulk skips decided rows unless overwrite, reports progress, and stops when cancelled', async () => {
    const { p } = provider();
    const list = [{ ...rows[0], decisionId: 'D0', decision: 'Yes' as const }, rows[1], rows[2], rows[3]];
    const seen: number[] = [];
    expect(await bulkDecision(p, list, 'No', false, (done) => seen.push(done))).toMatchObject({ saved: 3, skipped: 1, failed: [], cancelled: false });
    expect(seen.at(-1)).toBe(4);
    let n = 0;
    const r = await bulkDecision(p, list, 'Maybe', true, () => undefined, () => ++n > 2);
    expect(r).toMatchObject({ saved: 2, cancelled: true });
  });
  it('a failed save throws with the server\'s message', async () => {
    const { p } = provider(false);
    await expect(saveDecision(p, row('standalone'), 'Yes', null)).rejects.toThrow(/denied/);
  });
});
