/**
 * @fileoverview The Appeal Recommendation screen's columns, saved preferences and agent context. Pure.
 * Spec: Indiana_Tax_Expert/docs/superpowers/specs/2026-10-02-appeal-recommendation-screen-design.md §4, §6.
 */
import type { ColDef, ValueFormatterParams } from 'ag-grid-community';
import { DEFAULT_FILTERS, RECOMMENDATION_ORDER, RecommendationListRow } from './appeal-recommendation-list';

/** UserInfoEngine setting key (never browser storage); versioned so a later shape can migrate. */
export const PREFS_KEY = 'mj.appealRecommendations.listPrefs.v1';

type Fmt = ValueFormatterParams<RecommendationListRow>;
const money = (p: Fmt): string => (p.value == null ? '—' : '$' + Math.round(Number(p.value)).toLocaleString('en-US'));
const money2 = (p: Fmt): string => (p.value == null ? '—' : '$' + Number(p.value).toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 }));
const pct = (p: Fmt): string => (p.value == null ? '—' : `${(Number(p.value) * 100).toFixed(1)}%`);
const plain = (p: Fmt): string => (p.value == null || p.value === '' ? '—' : String(p.value));
const yesNo = (p: Fmt): string => (p.value ? 'Yes' : '');

export interface AppealRecColumn { key: string; label: string; colDef: ColDef<RecommendationListRow>; }

const col = (key: string, label: string, def: ColDef<RecommendationListRow>): AppealRecColumn => ({ key, label, colDef: { colId: key, headerName: label, ...def } });
const NUM = 'agNumberColumnFilter';
const TEXT = 'agTextColumnFilter';

/**
 * Every column the grid can show, in display order, with the value headers named for the year on screen
 * ("2026 AV", "2026 AV per Unit", "2025 AV"); null gives unnamed headers. Never a hard-coded year (spec §7 gap 5).
 */
/** The Appeal Rec Notes cell: the note, "✎" for an edit, "· template" for a fallback, "· facts changed" for a stale edit. */
export function recNoteCell(n: RecommendationListRow['recNote'] | undefined): string {
  if (!n?.text) return '—';
  return `${n.origin === 'edited' ? '✎ ' : ''}${n.text}${n.origin === 'template' ? ' · template' : ''}${n.factsChanged ? ' · facts changed' : ''}`;
}

export function columnsForYear(year: number | null): AppealRecColumn[] {
  const av = year != null ? `${year} AV` : 'AV';
  const priorAppeal = year != null ? `${year - 1} Appeal` : 'Prior-year Appeal';
  const currentBoard = year != null ? `${year} Board` : 'Current-year Board';
  const prior = year != null ? `${year - 1} AV` : 'Prior AV';
  return [
    col('workOrder', 'Work Order', { field: 'workOrder', width: 105, filter: NUM, valueFormatter: plain,
      headerTooltip: 'Tier-first order among workable subjects: Yes before Maybe, then High, Medium, Low, then savings at the ask. Blank outside the work list.' }),
    col('recommendation', 'Auto Rec', { field: 'recommendation', width: 110, filter: TEXT,
      headerTooltip: 'The rule\'s recommendation: Yes (Appeal), Maybe (Consider), No, or Not read.',
      cellClassRules: { 'arl-rec-yes': (p) => p.value === 'Yes', 'arl-rec-maybe': (p) => p.value === 'Maybe', 'arl-rec-no': (p) => p.value === 'No' },
      tooltipValueGetter: (p) => (p.data?.notAvailableReason ? `Not read: ${p.data.notAvailableReason}` : null) }),
    // part 3: the machine-drafted (or template, or edited) one-to-two sentence rationale; marks say how it was written
    col('recNote', 'Appeal Rec Notes', { width: 360, filter: TEXT, wrapText: false,
      valueGetter: (p) => recNoteCell(p.data?.recNote),
      tooltipValueGetter: (p) => (p.data?.recNote?.text ? `${p.data.recNote.text}${p.data.recNote.origin === 'template' ? ' (template: the draft did not pass the checker)' : ''}${p.data.recNote.origin === 'edited' ? ' (edited by a rep)' : ''}` : 'No note yet') }),
    col('decision', 'Rep Rec', { field: 'decision', width: 105, filter: TEXT, valueFormatter: plain,
      headerTooltip: 'Your own call. Marked when it differs from the Auto Rec, and when the Auto Rec has changed since you made it.',
      cellClassRules: { 'arl-rep-differs': (p) => !!p.data?.decisionDiffers, 'arl-rep-stale': (p) => !!p.data?.decisionRuleChanged },
      tooltipValueGetter: (p) => (p.data?.decision ? `${p.data.decidedBy ?? 'Unknown user'}${p.data.decisionReason ? ' · ' + p.data.decisionReason : ''}${p.data.decisionRuleChanged ? ' · the Auto Rec has changed since' : ''}` : null) }),
    col('tier', 'Tier', { field: 'tier', width: 95, filter: TEXT, valueFormatter: plain }),
    col('priorAppeal', priorAppeal, { width: 200, filter: TEXT,
      valueGetter: (p) => p.data?.priorAppeal?.text ?? '—',
      comparator: (_a, _b, na, nb) => statusRank(na.data?.priorAppeal?.code) - statusRank(nb.data?.priorAppeal?.code),
      headerTooltip: 'The prior year\'s appeal: the county\'s list reconciled with the board record (the board wins). Shown only; never an input to the recommendation.',
      tooltipValueGetter: (p) => (p.data?.priorAppeal ? `${p.data.priorAppeal.source ?? 'No record'}${p.data.priorAppeal.listAsOf ? ' · county list received ' + p.data.priorAppeal.listAsOf : ''}${p.data.priorAppeal.exemptionFiled ? ' · exemption filed' : ''}${p.data.priorAppeal.listDisagrees ? ' · the list disagrees with the board; the board governs' : ''}` : 'The status could not be read') }),
    col('currentBoard', currentBoard, { width: 170, filter: TEXT,
      valueGetter: (p) => (p.data?.currentBoard ? (p.data.currentBoard.code === 'not-appealed' ? 'No board record' : p.data.currentBoard.text) : '—'),
      headerTooltip: 'The board\'s record for the screen\'s year so far (no county list for this year yet).' }),
    col('taxpayer', 'Taxpayer Name', { field: 'taxpayerText', minWidth: 220, filter: TEXT, headerTooltip: 'The owner of record on the largest parcel; "+ N" when the parcels have other owners.' }),
    col('entity', 'Entity Name', { field: 'entityText', minWidth: 200, filter: TEXT, headerTooltip: 'The parent owner (latest Marion owner-portfolio run) of the largest parcel.' }),
    col('propertyName', 'Property Name', { field: 'displayName', minWidth: 180, filter: TEXT, valueFormatter: plain,
      headerTooltip: 'A confirmed property\'s name, else CoStar\'s (tagged).', cellClassRules: { 'arl-src-costar': (p) => p.data?.nameSource === 'CoStar' } }),
    col('propertyType', 'Property Type', { field: 'displayType', width: 160, filter: TEXT, valueFormatter: plain,
      cellClassRules: { 'arl-src-costar': (p) => p.data?.typeSource === 'CoStar', 'arl-src-class': (p) => p.data?.typeSource === 'Class code',
        'arl-type-disagrees': (p) => !!p.data?.typeDisagrees },
      tooltipValueGetter: (p) => (p.data ? `${p.data.typeSource ?? ''}${p.data.typeDisagrees ? ` · CoStar: ${p.data.costarType ?? '—'}; class code: ${p.data.classMappedType ?? '—'}` : ''}${p.data.mappedNeedsReview && p.data.typeSource === 'Class code' ? ' · mapping to confirm' : ''}` : null) }),
    col('secondaryType', 'Secondary Type', { field: 'displaySecondaryType', width: 190, filter: TEXT, valueFormatter: plain,
      cellClassRules: { 'arl-src-costar': (p) => p.data?.typeSource === 'CoStar' && !!p.data?.displaySecondaryType,
        'arl-src-class': (p) => p.data?.typeSource === 'Class code' && !!p.data?.displaySecondaryType },
      tooltipValueGetter: (p) => p.data?.typeSource ?? null }),
    col('parcel', 'Parcel', { field: 'parcelText', minWidth: 170, filter: TEXT, tooltipField: 'allParcelNumbers' }),
    col('card', 'Card', { field: 'cardGis', width: 95, sortable: false,
      // A control, not a link to the county: the county's report address no longer opens from another site (held-card.ts).
      cellRenderer: (p: { value: string | null }) => (p.value ? `<button type="button" class="arl-card-link" data-card-gis="${escapeAttr(p.value)}">Card ↗</button>` : 'not on file'),
      headerTooltip: 'Our held copy of the county\'s record card for the largest parcel, with its retrieval date; the drawer has every parcel\'s card.' }),
    col('address', 'Address', { field: 'address', minWidth: 220, filter: TEXT, valueFormatter: plain }),
    col('neighborhood', 'Neighborhood', { field: 'neighborhood', width: 130, filter: TEXT, valueFormatter: plain }),
    col('built', 'Built', { field: 'yearBuilt', width: 90, filter: NUM, valueFormatter: plain,
      tooltipValueGetter: (p) => (p.data?.effectiveYear != null ? `Effective year ${p.data.effectiveYear}` : null) }),
    col('acres', 'Acres', { field: 'acres', width: 95, filter: NUM, valueFormatter: (p) => (p.value == null ? '—' : Number(p.value).toFixed(2)) }),
    col('size', 'SF / Units / Keys', { field: 'denominator', width: 150, filter: NUM, valueFormatter: (p) => p.data?.denominatorText ?? '—',
      cellClassRules: { 'arl-fallback': (p) => !!p.data?.denominatorIsFallback } }),
    col('currentAV', av, { field: 'currentAV', width: 140, filter: NUM, valueFormatter: money, type: 'rightAligned' }),
    col('avPerUnit', `${av} per Unit`, { field: 'avPerUnit', width: 140, filter: NUM, type: 'rightAligned',
      valueFormatter: (p) => (p.value == null ? '—' : `${money2(p)}/${p.data?.unitLabel === 'SF' ? 'SF' : (p.data?.unitLabel ?? '').replace(/s$/, '')}`) }),
    col('priorAV', prior, { field: 'priorAV', width: 140, filter: NUM, valueFormatter: money, type: 'rightAligned',
      headerTooltip: 'The prior-year value as it stands after any board decision: the value the recommendation compares with.' }),
    col('change', 'Change', { field: 'changePct', width: 100, filter: NUM, valueFormatter: pct, type: 'rightAligned' }),
    col('note', 'Rep Notes', { field: 'note', minWidth: 220, flex: 1, filter: TEXT, valueFormatter: plain, tooltipField: 'note' }),
    col('parcelCount', 'Parcels', { field: 'memberCount', width: 95, filter: NUM }),
    col('typeGroup', 'Type', { field: 'typeGroup', width: 120, filter: TEXT, valueFormatter: plain }),
    col('classLabel', 'Class', { field: 'classLabel', width: 150, filter: TEXT, valueFormatter: plain }),
    col('ask', 'Ask', { field: 'ask', width: 130, filter: NUM, valueFormatter: money, type: 'rightAligned' }),
    col('floor', 'Floor', { field: 'floor', width: 130, filter: NUM, valueFormatter: money, type: 'rightAligned' }),
    col('savingsAtAsk', 'Savings at Ask', { field: 'savingsAtAsk', width: 140, filter: NUM, valueFormatter: money, type: 'rightAligned' }),
    col('taxAtIssue', 'Tax at Issue', { field: 'taxAtIssue', width: 130, filter: NUM, valueFormatter: money, type: 'rightAligned' }),
    col('likelihood', 'Likelihood', { field: 'likelihood', width: 115, filter: NUM, valueFormatter: pct, type: 'rightAligned' }),
    col('expectedSavings', 'Expected Savings', { field: 'expectedSavings', width: 150, filter: NUM, valueFormatter: money, type: 'rightAligned' }),
    col('strength', 'Strength', { field: 'strength', width: 105, filter: NUM, valueFormatter: (p) => (p.value == null ? '—' : `${p.value} of ${p.data?.strengthMax ?? '?'}`) }),
    col('against', 'Against', { field: 'against', width: 105, filter: NUM, valueFormatter: (p) => (p.value == null ? '—' : `${p.value} (${p.data?.againstLevel ?? ''})`) }),
    col('exempt', 'Exempt', { field: 'exempt', width: 95, valueFormatter: yesNo }),
    col('alreadyAppealed', 'Already Appealed', { field: 'alreadyAppealed', width: 140, valueFormatter: yesNo }),
    col('existingRep', 'Representative on Record', { field: 'existingRep', minWidth: 200, filter: TEXT, valueFormatter: plain }),
    col('ruleVersion', 'Rule Version', { field: 'ruleVersion', width: 190, filter: TEXT }),
  ];
}

/** The catalogue with unnamed value headers: for keys and labels that do not depend on the year. */
export const APPEAL_REC_COLUMNS: AppealRecColumn[] = columnsForYear(null);

/** Status order for sorting the appeal column (most advanced first; unknown last). */
const STATUS_ORDER = ['at-ibtr', 'reduced', 'board-pending', 'open-reduction-entered', 'open', 'increased', 'sustained', 'closed-reduced',
  'withdrawal-pending', 'withdrawn', 'closed-no-change', 'not-appealed'];
function statusRank(code: string | undefined): number { return code ? STATUS_ORDER.indexOf(code) : STATUS_ORDER.length; }

export const DEFAULT_VISIBLE_COLUMNS = ['workOrder', 'recommendation', 'recNote', 'decision', 'tier', 'priorAppeal', 'taxpayer', 'entity', 'propertyName', 'propertyType', 'secondaryType',
  'parcel', 'card', 'address', 'neighborhood', 'built', 'acres', 'size', 'currentAV', 'avPerUnit', 'priorAV', 'change', 'note'];

/** The default columns of the first release (2026-10-02): saved preferences without seenColumns knew only these. */
const V1_COLUMNS = ['workOrder', 'recommendation', 'tier', 'taxpayer', 'entity', 'propertyName', 'parcel', 'address', 'neighborhood',
  'built', 'acres', 'size', 'currentAV', 'avPerUnit', 'priorAV', 'change', 'note'];

/** Escapes a value placed in an HTML attribute by a cell renderer (renderers return raw HTML strings). */
function escapeAttr(v: string): string {
  return v.replace(/&/g, '&amp;').replace(/"/g, '&quot;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
}

export type SortMode = 'work' | 'av';
export interface AppealRecPrefs {
  visibleColumns: string[];
  /** Every column key this account has been offered; a new default column not in it is shown once. */
  seenColumns: string[];
  recommendations: string[];
  typeGroup: string | null;
  neighborhood: string | null;
  hasNote: boolean;
  undecided: boolean; differs: boolean; ruleChanged: boolean; typeDisagrees: boolean; factsChanged: boolean;
  sortMode: SortMode;
  priorAppeal: 'any' | 'appealed' | 'not-appealed';
}

/** First open: Auto Rec Yes and Maybe, undecided only, in work order (plan revision 1, O6). */
export const DEFAULT_PREFS: AppealRecPrefs = {
  visibleColumns: DEFAULT_VISIBLE_COLUMNS, seenColumns: APPEAL_REC_COLUMNS.map((c) => c.key), recommendations: [...DEFAULT_FILTERS.recommendations],
  typeGroup: null, neighborhood: null, hasNote: false, undecided: true, differs: false, ruleChanged: false, typeDisagrees: false, factsChanged: false, sortMode: 'work',
  priorAppeal: 'any',
};

const KNOWN_KEYS = new Set(APPEAL_REC_COLUMNS.map((c) => c.key));
const strOrNull = (v: unknown): string | null => (typeof v === 'string' && v.length ? v : null);

/** A stored setting -> preferences; anything unreadable falls back to the defaults, field by field. */
export function parsePrefs(raw: string | undefined | null): AppealRecPrefs {
  let o: Record<string, unknown> = {};
  try { const p: unknown = raw ? JSON.parse(raw) : {}; if (p && typeof p === 'object') o = p as Record<string, unknown>; } catch { o = {}; }
  const cols = Array.isArray(o['visibleColumns']) ? (o['visibleColumns'] as unknown[]).filter((k): k is string => typeof k === 'string' && KNOWN_KEYS.has(k)) : [];
  const recs = Array.isArray(o['recommendations']) ? (o['recommendations'] as unknown[]).filter((k): k is string => typeof k === 'string' && (RECOMMENDATION_ORDER as string[]).includes(k)) : [];
  const stored = raw != null && Object.keys(o).length > 0;
  const seen = Array.isArray(o['seenColumns']) ? (o['seenColumns'] as unknown[]).filter((k): k is string => typeof k === 'string') : stored ? V1_COLUMNS : [];
  // a default column this account has never been offered is shown once; one it chose to hide stays hidden
  const added = DEFAULT_VISIBLE_COLUMNS.filter((k) => !seen.includes(k) && !cols.includes(k));
  const visible = cols.length ? APPEAL_REC_COLUMNS.map((c) => c.key).filter((k) => cols.includes(k) || added.includes(k)) : [...DEFAULT_PREFS.visibleColumns];
  const bool = (k: string, d: boolean): boolean => (typeof o[k] === 'boolean' ? (o[k] as boolean) : d);
  return {
    // copies, never the shared defaults: a caller that sorts or edits its prefs must not change them for everyone
    visibleColumns: visible,
    seenColumns: APPEAL_REC_COLUMNS.map((c) => c.key),
    recommendations: recs.length ? recs : [...DEFAULT_PREFS.recommendations],
    typeGroup: strOrNull(o['typeGroup']), neighborhood: strOrNull(o['neighborhood']), hasNote: o['hasNote'] === true,
    undecided: bool('undecided', stored ? false : DEFAULT_PREFS.undecided), differs: bool('differs', false), ruleChanged: bool('ruleChanged', false),
    typeDisagrees: bool('typeDisagrees', false), factsChanged: bool('factsChanged', false), sortMode: o['sortMode'] === 'av' ? 'av' : 'work',
    priorAppeal: o['priorAppeal'] === 'appealed' || o['priorAppeal'] === 'not-appealed' ? o['priorAppeal'] : 'any',
  };
}

export const serializePrefs = (p: AppealRecPrefs): string => JSON.stringify(p);

/**
 * What the agent sees: counts, the filters in words, and the selected subject's verdict and public figures. Never the Rep
 * Notes text (practitioner's private working notes), never an edited Appeal Rec Note's text, and never the ask, the floor
 * or a savings figure, any of which can carry a confidential sale price.
 */
export function buildAgentContext(a: { year: number | null; all: RecommendationListRow[]; shown: RecommendationListRow[]; selected: RecommendationListRow | null; filterSummary: string }): Record<string, unknown> {
  const counts = Object.fromEntries(RECOMMENDATION_ORDER.map((r) => [r, a.all.filter((x) => x.recommendation === r).length]));
  const rep = { Yes: 0, No: 0, Maybe: 0, Undecided: 0 };
  for (const x of a.all) { if (x.decision) rep[x.decision]++; else rep.Undecided++; }
  const s = a.selected;
  return {
    Screen: 'Appeal Recommendation', AssessmentYear: a.year, Total: a.all.length, Shown: a.shown.length, AutoRecCounts: counts, RepRecCounts: rep, Filters: a.filterSummary,
    Selected: s ? {
      // the Rep Rec enters the agent context as counts only (RepRecCounts above; spec §5.1)
      AutoRec: s.recommendation, PropertyType: s.displayType, TypeSource: s.typeSource, Tier: s.tier, PriorYearAppeal: s.priorAppeal?.text ?? null, WorkOrder: s.workOrder, Address: s.address, Taxpayer: s.taxpayerName, Entity: s.entityName,
      Parcels: s.memberCount, CurrentAV: s.currentAV, PriorAVAsDetermined: s.priorAV, AVPerUnit: s.avPerUnit, Unit: s.unitLabel || null,
      // never the ask, the floor or a savings figure: the ask can be a sale comparable's price per unit, so any of them can
      // disclose a confidential SDF price (IC 6-1.1-35-9) to the outside model (spec 2026-10-03 §9.2, the same rule as the notes)
      Likelihood: s.likelihood, HasNote: !!s.note,
      // a machine-written note carries no price; an edited one is the rep's words, so only its origin (part 3)
      RecNote: s.recNote?.origin ? (s.recNote.origin === 'edited' ? { Origin: 'edited' } : { Text: s.recNote.text, Origin: s.recNote.origin }) : null,
    } : null,
  };
}
