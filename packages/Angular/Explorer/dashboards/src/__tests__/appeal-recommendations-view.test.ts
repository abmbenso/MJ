import { describe, it, expect } from 'vitest';
import { readFileSync } from 'node:fs';
import type { indianataxvwAppealRecommendationListEntityType } from 'mj_generatedentities';
import { toListRow, DEFAULT_FILTERS } from '../AppealRecommendations/appeal-recommendation-list';
import {
  APPEAL_REC_COLUMNS, DEFAULT_VISIBLE_COLUMNS, columnsForYear, parsePrefs, serializePrefs, buildAgentContext, PREFS_KEY,
} from '../AppealRecommendations/appeal-recommendations-view';

const fx = JSON.parse(readFileSync(`${process.cwd()}/src/__tests__/fixtures/appeal-recommendation-list-rows.json`, 'utf8')) as { rows: indianataxvwAppealRecommendationListEntityType[] };
const rows = fx.rows.map(toListRow);

describe('the columns', () => {
  it('shows the user\'s columns by default, in order, after the work order, recommendation and tier', () => {
    expect(DEFAULT_VISIBLE_COLUMNS).toEqual(['workOrder', 'recommendation', 'recNote', 'decision', 'tier', 'priorAppeal', 'taxpayer', 'entity', 'propertyName', 'propertyType', 'secondaryType',
      'parcel', 'card', 'address', 'neighborhood', 'built', 'acres', 'size', 'currentAV', 'avPerUnit', 'priorAV', 'change', 'note']);
    expect(APPEAL_REC_COLUMNS.find((c) => c.key === 'recommendation')!.label).toBe('Auto Rec');
    expect(APPEAL_REC_COLUMNS.find((c) => c.key === 'decision')!.label).toBe('Rep Rec');
    expect(APPEAL_REC_COLUMNS.find((c) => c.key === 'note')!.label).toBe('Rep Notes');
    expect(APPEAL_REC_COLUMNS.find((c) => c.key === 'recNote')!.label).toBe('Appeal Rec Notes');
  });
  it('the Card cell is a control carrying the county parcel number, not a link to the county address', () => {
    const render = APPEAL_REC_COLUMNS.find((c) => c.key === 'card')!.colDef.cellRenderer as (p: { value: string | null }) => string;
    const html = render({ value: '9990001' });
    expect(html).toContain('data-card-gis="9990001"');
    expect(html).toContain('Card');
    expect(html).not.toContain('maps.indy.gov');
    expect(render({ value: null })).toBe('not on file');
    expect(render({ value: '"><script>' })).not.toContain('<script>');
    expect(APPEAL_REC_COLUMNS.find((c) => c.key === 'card')!.colDef.field).toBe('cardGis');
  });
  it('the Appeal Rec Notes cell marks a template note, an edited note and facts changed since an edit (part 3)', () => {
    const fmt = APPEAL_REC_COLUMNS.find((c) => c.key === 'recNote')!.colDef.valueGetter as (p: { data: unknown }) => string;
    const base = { ...rows[0] };
    expect(fmt({ data: { ...base, recNote: { id: 'N', text: 'Yes — x.', origin: 'drafted', factsChanged: false } } })).toBe('Yes — x.');
    expect(fmt({ data: { ...base, recNote: { id: 'N', text: 'Yes — x.', origin: 'template', factsChanged: false } } })).toBe('Yes — x. · template');
    expect(fmt({ data: { ...base, recNote: { id: 'N', text: 'Yes — mine.', origin: 'edited', factsChanged: true } } })).toBe('✎ Yes — mine. · facts changed');
    expect(fmt({ data: { ...base, recNote: { id: null, text: null, origin: null, factsChanged: false } } })).toBe('—');
  });
  it('every column has a unique key and a header; the optional ones start hidden', () => {
    const keys = APPEAL_REC_COLUMNS.map((c) => c.key);
    expect(new Set(keys).size).toBe(keys.length);
    expect(APPEAL_REC_COLUMNS.every((c) => c.label.length > 0 && c.colDef.colId === c.key)).toBe(true);
    expect(APPEAL_REC_COLUMNS.filter((c) => !DEFAULT_VISIBLE_COLUMNS.includes(c.key)).map((c) => c.key))
      .toEqual(expect.arrayContaining(['ask', 'savingsAtAsk', 'taxAtIssue', 'likelihood', 'expectedSavings', 'strength', 'exempt', 'alreadyAppealed']));
  });
  it('names the year in the value headers (final review I2)', () => {
    const labels = columnsForYear(2027).map((c) => c.colDef.headerName);
    expect(labels).toEqual(expect.arrayContaining(['2027 AV', '2027 AV per Unit', '2026 AV']));
    expect(labels.some((l) => /2025/.test(String(l)))).toBe(false);
  });

  it('the 2025 AV header says it is the value as determined', () => {
    expect(APPEAL_REC_COLUMNS.find((c) => c.key === 'priorAV')!.colDef.headerTooltip).toMatch(/after any board decision/);
  });
});

describe('saved preferences', () => {
  it('round-trip, and fall back to the defaults on anything malformed', () => {
    const p = { ...parsePrefs(null), visibleColumns: ['workOrder', 'address'], recommendations: ['No'], typeGroup: 'Office', hasNote: true, sortMode: 'av' as const };
    expect(parsePrefs(serializePrefs(p))).toEqual(p);
    expect(parsePrefs('not json').recommendations.sort()).toEqual([...DEFAULT_FILTERS.recommendations].sort());
    expect(parsePrefs(JSON.stringify({ visibleColumns: ['bogus'], recommendations: ['Perhaps'] }))).toMatchObject({ visibleColumns: DEFAULT_VISIBLE_COLUMNS, recommendations: ['Yes', 'Maybe'] });
  });

  it('first open: Auto Rec Yes and Maybe, undecided only, in work order (revision 1, O6)', () => {
    expect(parsePrefs(null)).toMatchObject({ recommendations: ['Yes', 'Maybe'], undecided: true, sortMode: 'work' });
  });

  it('preferences saved before the new columns existed show them once; a column the user hid stays hidden', () => {
    const v1 = JSON.stringify({ visibleColumns: ['workOrder', 'recommendation', 'tier', 'address'], recommendations: ['Yes'] });
    const p = parsePrefs(v1);
    expect(p.visibleColumns).toEqual(expect.arrayContaining(['decision', 'card', 'propertyType', 'secondaryType']));
    expect(p.visibleColumns).not.toContain('taxpayer');            // hidden by the user in v1, stays hidden
    expect(p.undecided).toBe(false);                                // a stored v1 preference keeps its old list
    const again = parsePrefs(serializePrefs({ ...p, visibleColumns: p.visibleColumns.filter((k) => k !== 'card') }));
    expect(again.visibleColumns).not.toContain('card');             // hidden after being offered: stays hidden
    expect(PREFS_KEY).toBe('mj.appealRecommendations.listPrefs.v1');
  });
});

describe('saved preferences from before part 3', () => {
  it('gain the Appeal Rec Notes column after the Auto Rec', () => {
    const before = DEFAULT_VISIBLE_COLUMNS.filter((k) => k !== 'recNote');
    const p = parsePrefs(JSON.stringify({ visibleColumns: before, seenColumns: APPEAL_REC_COLUMNS.map((c) => c.key).filter((k) => k !== 'recNote') }));
    expect(p.visibleColumns).toContain('recNote');
  });
});

describe('buildAgentContext', () => {
  it('carries a machine-written Appeal Rec Note, but an edited one only as "edited" (part 3)', () => {
    const drafted = buildAgentContext({ year: 2026, all: rows, shown: rows, selected: { ...rows[0], recNote: { id: 'N', text: 'Yes — 4 signals support a lower value.', origin: 'drafted', factsChanged: false } }, filterSummary: '' });
    expect((drafted['Selected'] as Record<string, unknown>)['RecNote']).toEqual({ Text: 'Yes — 4 signals support a lower value.', Origin: 'drafted' });
    const edited = buildAgentContext({ year: 2026, all: rows, shown: rows, selected: { ...rows[0], recNote: { id: 'N', text: 'Yes — MY OWN WORDS.', origin: 'edited', factsChanged: false } }, filterSummary: '' });
    expect((edited['Selected'] as Record<string, unknown>)['RecNote']).toEqual({ Origin: 'edited' });
    expect(JSON.stringify(edited)).not.toContain('MY OWN WORDS');
  });
  it('counts by recommendation and describes the selected subject without its note', () => {
    const selected = { ...rows[0], note: 'PRIVATE NOTE TEXT' };
    const ctx = buildAgentContext({ year: 2026, all: rows, shown: rows.slice(0, 3), selected, filterSummary: 'Yes, Maybe' });
    expect(ctx['AutoRecCounts']).toEqual({ Yes: 4, Maybe: 0, No: 1, Exempt: 1, 'Not read': 0 });
    expect(ctx['RepRecCounts']).toEqual({ Yes: 0, No: 0, Maybe: 0, Undecided: 6 });
    expect(ctx['Shown']).toBe(3);
    expect((ctx['Selected'] as Record<string, unknown>)['AutoRec']).toBe('Yes');
    expect(JSON.stringify(ctx)).not.toContain('PRIVATE NOTE TEXT');
    expect((ctx['Selected'] as Record<string, unknown>)['HasNote']).toBe(true);
    // the Rep Rec enters the agent context as counts only (spec §5.1; final review M2)
    expect(Object.keys(ctx['Selected'] as Record<string, unknown>)).not.toContain('RepRec');
    expect(Object.keys(ctx['Selected'] as Record<string, unknown>)).not.toContain('RepRecDiffers');
  });
  it('never carries the ask or a savings figure: either can disclose a confidential SDF price (IC 6-1.1-35-9; spec §9.2)', () => {
    const selected = { ...rows[0], ask: 1234567, savingsAtAsk: 76543, expectedSavings: 54321 };
    const ctx = buildAgentContext({ year: 2026, all: rows, shown: rows, selected, filterSummary: '' });
    const keys = Object.keys(ctx['Selected'] as Record<string, unknown>);
    for (const k of ['Ask', 'SavingsAtAsk', 'ExpectedSavings', 'Floor']) expect(keys).not.toContain(k);
    const json = JSON.stringify(ctx);
    for (const v of ['1234567', '76543', '54321']) expect(json).not.toContain(v);
  });
});
