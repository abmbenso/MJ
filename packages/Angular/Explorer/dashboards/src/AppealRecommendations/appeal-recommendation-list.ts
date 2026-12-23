/**
 * @fileoverview The Appeal Recommendation screen's data: one row per current appeal recommendation, read from the view
 * indiana_tax.vwAppealRecommendationList (mj-indiana-tax migration V202610030900), which rolls multi-parcel subjects up
 * in SQL. Pure helpers plus two thin data calls, after PropertySearch/appeal-reasoning.ts.
 *
 * Spec: Indiana_Tax_Expert/docs/superpowers/specs/2026-10-02-appeal-recommendation-screen-design.md §4-§6.
 * MemberJunction guides followed: guides/DASHBOARD_BEST_PRACTICES.md ("Load Once, Filter Client-Side", "ResultType
 * Guidelines"); .claude/rules/data-access.md (MaxRows on every read, Save()/Delete() return booleans).
 *
 * Practitioner only. A note never enters a figure, a grade or a verdict.
 */
import { IMetadataProvider, RunView } from '@memberjunction/core';
import type { indianataxAppealRecommendationDecisionEntity, indianataxAppealRecommendationNoteEntity, indianataxvwAppealRecommendationListEntityType } from 'mj_generatedentities';
import { reasoningRows } from '../PropertySearch/appeal-reasoning';
import { buildVerifyLink, MARION_COUNTY_NUMBER } from '../PropertySearch/property-search-county';
import type { PropertyStatus } from './appeal-status';

export const APPEAL_RECOMMENDATION_LIST_ENTITY = 'Appeal Recommendation List';
export const APPEAL_RECOMMENDATION_NOTES_ENTITY = 'Appeal Recommendation Notes';
export const APPEAL_RECOMMENDATION_DECISIONS_ENTITY = 'Appeal Recommendation Decisions';

/** The practitioner's own call (Rep Rec), apart from the rule's (Auto Rec). */
export type RepRec = indianataxAppealRecommendationDecisionEntity['Decision'];
export type RepRecReason = NonNullable<indianataxAppealRecommendationDecisionEntity['ReasonCode']>;
/** Why a Rep Rec differs from the Auto Rec, both directions (plan revision 1, B6). */
export const DECISION_REASONS: Array<{ code: RepRecReason; label: string }> = [
  { code: 'owner-information', label: 'Information from the owner' },
  { code: 'condition-or-vacancy', label: 'Condition or vacancy' },
  { code: 'recent-sale', label: 'A recent sale' },
  { code: 'value-already-agreed', label: 'Value already agreed' },
  { code: 'data-error', label: 'A data error' },
  { code: 'evidence-stronger-than-rule', label: 'Evidence stronger than the rule shows' },
  { code: 'evidence-weaker-than-rule', label: 'Evidence weaker than the rule shows' },
  { code: 'client-relationship', label: 'Client relationship' },
  { code: 'other', label: 'Other (say why in Rep Notes)' },
];
/** About 10,300 rows today; the cap is a tripwire, not a page size. */
export const LIST_MAX_ROWS = 15000;

type ViewRow = indianataxvwAppealRecommendationListEntityType;
/** The Auto Rec as the screen shows it. An exempt subject reads Exempt whatever its stored verdict (2026-10-04). */
export type Recommendation = 'Yes' | 'Maybe' | 'No' | 'Exempt' | 'Not read';

export const RECOMMENDATION_LABEL: Record<string, Recommendation> = { Appeal: 'Yes', Consider: 'Maybe', No: 'No', 'not-available': 'Not read' };
export const RECOMMENDATION_ORDER: Recommendation[] = ['Yes', 'Maybe', 'No', 'Exempt', 'Not read'];
const UNIT_LABEL: Record<string, string> = { '$/SF': 'SF', '$/unit': 'units', '$/key': 'keys', '$/acre': 'acres' };

/** One row of the screen. Field names are the screen's; `id` is the AppealRecommendation row. */
export interface RecommendationListRow {
  id: string; assessmentYear: number; subjectKind: string; subjectParcelId: string | null; propertyId: string | null; groupingStatus: string | null;
  recommendation: Recommendation; verdict: string; notAvailableReason: string | null; tier: string | null;
  workOrder: number | null; isWorkable: boolean;
  taxpayerName: string | null; taxpayerText: string; entityName: string | null; entityText: string; propertyName: string | null;
  leadParcelId: string | null; parcelNumber: string | null; parcelText: string; allParcelNumbers: string; memberCount: number;
  address: string | null; neighborhood: string | null; yearBuilt: number | null; effectiveYear: number | null; acres: number | null;
  typeGroup: string | null; classLabel: string | null;
  denominator: number | null; unit: string | null; unitLabel: string; denominatorText: string; denominatorIsFallback: boolean;
  currentAV: number | null; avPerUnit: number | null; priorAV: number | null; changePct: number | null;
  ask: number | null; floor: number | null; savingsAtAsk: number | null; taxAtIssue: number | null; likelihood: number | null; expectedSavings: number | null;
  strength: number | null; strengthMax: number | null; against: number | null; againstLevel: string | null;
  exempt: boolean; alreadyAppealed: boolean; existingRep: string | null; ruleVersion: string;
  noteId: string | null; note: string | null;
  /** Every member, largest AV first: its parcel number, owner of record and parent owner ('—' where none). */
  members: Array<{ parcelNumber: string; gis: string | null; owner: string; entity: string; cardUrl: string | null }>;
  /** The prior year's appeal status and the current year's board activity (part 2), set by the screen after its status read; null until then or when the read failed. Shown only, never an input to anything. */
  priorAppeal: PropertyStatus | null; currentBoard: PropertyStatus | null;
  /** The county record card of the lead parcel (Property Search's buildVerifyLink); null where none can be built. */
  cardUrl: string | null;
  /** The lead parcel's 7-digit county number: what the Card link opens our held copy by (held-card.ts). */
  cardGis: string | null;
  subClass: string | null;
  /** The Rep Rec: the practitioner's own call, with what the Auto Rec said when it was made. */
  decision: RepRec | null; decisionId: string | null; decisionReason: string | null; decisionRuleVerdict: string | null;
  decisionDiffers: boolean; decisionRuleChanged: boolean; decidedBy: string | null;
  /** Name, type and secondary type: CoStar first, else the class code (spec §5.8); typeSource says which. */
  displayName: string | null; nameSource: 'Confirmed' | 'CoStar' | null; displayType: string | null; displaySecondaryType: string | null; typeSource: string | null;
  typeDisagrees: boolean; mappedNeedsReview: boolean;
  costarType: string | null; costarSecondaryType: string | null; classMappedType: string | null; classMappedSecondaryType: string | null;
  /** The parcel numbers the note was written for, and whether they differ from today's members. */
  noteMemberParcels: string | null; noteMembersChanged: boolean;
  /** The Appeal Rec Note (part 3): machine-drafted, template, or the rep's edit; factsChanged marks an edit whose facts moved. */
  recNote: RecNoteSummary;
}

export interface RecNoteSummary { id: string | null; text: string | null; origin: 'drafted' | 'template' | 'edited' | null; factsChanged: boolean }

const recNoteOrigin = (v: unknown): RecNoteSummary['origin'] => (v === 'drafted' || v === 'template' || v === 'edited' ? v : null);

const num = (v: unknown): number | null => (v == null || v === '' ? null : Number(v));
const str = (v: unknown): string | null => (v == null || v === '' ? null : String(v));
const splitList = (v: unknown, sep: string): string[] => (v == null || v === '' ? [] : String(v).split(sep));
const sameParcels = (a: string, b: string): boolean => {
  const norm = (s: string): string => s.split(';').map((x) => x.trim()).filter(Boolean).sort().join(';');
  return norm(a) === norm(b);
};

/** A usable county parcel number, or null ('—' and blanks give null). */
const gisOf = (gis: string | null): string | null => (gis && gis.trim() && gis !== '—' ? gis.trim() : null);

/** A Marion record-card link from a GIS parcel number, or null ('—' and blanks give null). */
function cardUrlOf(parcelNumber: string | null, gis: string | null, year: number | null): string | null {
  const g = gis && gis !== '—' ? gis : null;
  return buildVerifyLink({ countyNumber: MARION_COUNTY_NUMBER, slug: 'marion', parcelNumber, gisParcelNumber: g, assessmentYear: year }).url;
}

/** The members, from the view's aligned lists (AllParcelNumbers / AllGISParcelNumbers '; ', MemberOwners / MemberEntities ' | '). */
function membersOf(v: ViewRow): RecommendationListRow['members'] {
  const parcels = splitList(v.AllParcelNumbers, '; ');
  const gis = splitList(v.AllGISParcelNumbers, '; ');
  const owners = splitList(v.MemberOwners, ' | ');
  const entities = splitList(v.MemberEntities, ' | ');
  return parcels.map((parcelNumber, i) => ({ parcelNumber, gis: gis[i] && gis[i] !== '—' ? gis[i] : null, owner: owners[i] ?? '—', entity: entities[i] ?? '—',
    cardUrl: cardUrlOf(parcelNumber, gis[i] ?? null, num(v.AssessmentYear)) }));
}

const others = (n: number, one: string, many: string): string => (n > 1 ? ` + ${n - 1} ${n - 1 === 1 ? one : many}` : '');

/** A view row -> the screen's row: labels, "+ N" texts, units. */
export function toListRow(v: ViewRow): RecommendationListRow {
  const memberCount = num(v.MemberCount) ?? 1;
  const ownerCount = num(v.OwnerCount) ?? 1;
  const entityCount = num(v.EntityCount) ?? 0;
  const taxpayerName = str(v.TaxpayerName);
  const entityName = str(v.EntityName);
  const parcelNumber = str(v.LeadParcelNumber);
  const denominator = num(v.Denominator);
  const unit = str(v.UnitOfComparison);
  const unitLabel = unit ? UNIT_LABEL[unit] ?? unit.replace(/^\$\//, '') : '';
  const workOrder = num(v.WorkOrder);
  return {
    id: String(v.ID), assessmentYear: Number(v.AssessmentYear), subjectKind: String(v.SubjectKind), subjectParcelId: str(v.SubjectParcelID), propertyId: str(v.PropertyID),
    groupingStatus: str(v.GroupingStatus),
    recommendation: v.Exempt ? 'Exempt' : (RECOMMENDATION_LABEL[String(v.Verdict)] ?? 'Not read'), verdict: String(v.Verdict), notAvailableReason: str(v.NotAvailableReason), tier: str(v.ConfidenceTier),
    workOrder, isWorkable: workOrder != null,
    taxpayerName, taxpayerText: `${taxpayerName ?? '—'}${others(ownerCount, 'other owner', 'other owners')}`,
    entityName, entityText: entityName ? `${entityName}${others(entityCount, 'other', 'others')}` : '—',
    propertyName: str(v.PropertyName),
    leadParcelId: str(v.LeadParcelID), parcelNumber, parcelText: `${parcelNumber ?? '—'}${memberCount > 1 ? ` + ${memberCount - 1} more` : ''}`,
    allParcelNumbers: str(v.AllParcelNumbers) ?? '', memberCount,
    address: str(v.Address), neighborhood: str(v.Neighborhood), yearBuilt: num(v.YearBuilt), effectiveYear: num(v.EffectiveYear), acres: num(v.AcresTotal),
    typeGroup: str(v.PropertyTypeGroup), classLabel: str(v.PropertyClassLabel),
    denominator, unit, unitLabel,
    denominatorText: denominator != null && denominator > 0 ? `${Math.round(denominator).toLocaleString('en-US')} ${unitLabel}` : '—',
    denominatorIsFallback: !!v.DenominatorIsFallback,
    currentAV: num(v.CurrentAV), avPerUnit: num(v.AVPerUnit), priorAV: num(v.PriorAVAsDetermined), changePct: num(v.ChangePct),
    ask: num(v.AskValue), floor: num(v.FloorValue), savingsAtAsk: num(v.EstSavingsAtAsk), taxAtIssue: num(v.TaxAtIssue),
    likelihood: num(v.LikelihoodDecided), expectedSavings: num(v.ExpectedSavingsBase),
    strength: num(v.StrengthScore), strengthMax: num(v.StrengthMax), against: num(v.AgainstScore), againstLevel: str(v.AgainstLevel),
    exempt: !!v.Exempt, alreadyAppealed: !!v.AlreadyAppealed, existingRep: str(v.ExistingRep), ruleVersion: String(v.MethodologyVersion),
    noteId: str(v.NoteID), note: str(v.Note),
    recNote: { id: str(v.RecNoteID), text: str(v.RecNoteText), origin: recNoteOrigin(v.RecNoteOrigin), factsChanged: !!v.RecNoteFactsChangedSinceEdit },
    members: membersOf(v),
    noteMemberParcels: str(v.NoteMemberParcels),
    noteMembersChanged: !!v.NoteID && !!v.NoteMemberParcels && !sameParcels(String(v.NoteMemberParcels), String(v.AllParcelNumbers ?? '')),
    cardUrl: cardUrlOf(parcelNumber, str(v.LeadGISParcelNumber), num(v.AssessmentYear)),
    cardGis: gisOf(str(v.LeadGISParcelNumber)),
    subClass: str(v.PropertySubClass),
    decision: (str(v.Decision) as RepRec | null), decisionId: str(v.DecisionID), decisionReason: str(v.DecisionReason),
    // any call on an exempt subject differs from its Exempt Auto Rec
    decisionRuleVerdict: str(v.DecisionRuleVerdict), decisionDiffers: !!v.DecisionDiffers || (!!v.Exempt && v.Decision != null), decisionRuleChanged: !!v.DecisionRuleChanged,
    decidedBy: str(v.DecidedBy),
    displayName: str(v.DisplayName), nameSource: str(v.PropertyName) ? 'Confirmed' : str(v.DisplayName) ? 'CoStar' : null, displayType: str(v.DisplayType), displaySecondaryType: str(v.DisplaySecondaryType),
    typeSource: str(v.TypeSource), typeDisagrees: !!v.TypeDisagrees, mappedNeedsReview: !!v.ClassMappedNeedsReview,
    costarType: str(v.CoStarType), costarSecondaryType: str(v.CoStarSecondaryType),
    classMappedType: str(v.ClassMappedType), classMappedSecondaryType: str(v.ClassMappedSecondaryType),
    priorAppeal: null, currentBoard: null,
  };
}

export interface ListFilters {
  text: string;
  recommendations: Set<string>;
  /** Empty = all. */
  typeGroups: string[];
  neighborhoods: string[];
  hasNote: boolean;
  /** Rep Rec filters (plan 2026-10-03): no Rep Rec yet; Rep Rec differs from the Auto Rec; Auto Rec changed since; type sources disagree. */
  undecided?: boolean; differs?: boolean; ruleChanged?: boolean; typeDisagrees?: boolean;
  /** Edited Appeal Rec Notes whose facts changed after the edit (part 3). */
  factsChanged?: boolean;
  /** The prior year's appeal (part 2): 'appealed' or 'not-appealed'; a property whose status could not be read is in neither. */
  priorAppeal?: 'any' | 'appealed' | 'not-appealed';
}
export const DEFAULT_FILTERS: ListFilters = { text: '', recommendations: new Set(['Yes', 'Maybe']), typeGroups: [], neighborhoods: [], hasNote: false,
  undecided: false, differs: false, ruleChanged: false, typeDisagrees: false, factsChanged: false };

function matchesText(r: RecommendationListRow, needle: string): boolean {
  if (!needle) return true;
  return [r.taxpayerName, r.entityName, r.propertyName, r.displayName, r.allParcelNumbers, r.parcelNumber, r.address]
    .some((v) => v != null && v.toLowerCase().includes(needle));
}

export function applyFilters(rows: RecommendationListRow[], f: ListFilters): RecommendationListRow[] {
  const needle = f.text.trim().toLowerCase();
  return rows.filter((r) => f.recommendations.has(r.recommendation)
    && (!f.typeGroups.length || (r.typeGroup != null && f.typeGroups.includes(r.typeGroup)))
    && (!f.neighborhoods.length || (r.neighborhood != null && f.neighborhoods.includes(r.neighborhood)))
    && (!f.hasNote || !!r.note)
    && (!f.undecided || r.decision == null)
    && (!f.differs || r.decisionDiffers)
    && (!f.ruleChanged || r.decisionRuleChanged)
    && (!f.typeDisagrees || r.typeDisagrees)
    && (!f.factsChanged || r.recNote.factsChanged)
    && (!f.priorAppeal || f.priorAppeal === 'any'
      || (f.priorAppeal === 'appealed' ? !!r.priorAppeal && r.priorAppeal.code !== 'not-appealed' : !!r.priorAppeal && r.priorAppeal.code === 'not-appealed'))
    && matchesText(r, needle));
}

/** The work order first; everything outside it (No, Not read, exempt, already appealed) after, largest AV first. */
export function workOrderSort(rows: RecommendationListRow[]): RecommendationListRow[] {
  return [...rows].sort((a, b) => {
    if (a.workOrder != null && b.workOrder != null) return a.workOrder - b.workOrder;
    if (a.workOrder != null) return -1;
    if (b.workOrder != null) return 1;
    return (b.currentAV ?? 0) - (a.currentAV ?? 0) || (a.id < b.id ? -1 : 1);
  });
}

export interface ListTotals { count: number; currentAV: number; savingsAtAsk: number; expectedSavings: number; }
export function totals(rows: RecommendationListRow[]): ListTotals {
  return rows.reduce((t, r) => ({ count: t.count + 1, currentAV: t.currentAV + (r.currentAV ?? 0), savingsAtAsk: t.savingsAtAsk + (r.savingsAtAsk ?? 0),
    expectedSavings: t.expectedSavings + (r.expectedSavings ?? 0) }), { count: 0, currentAV: 0, savingsAtAsk: 0, expectedSavings: 0 });
}

/** One export row: plain values under the screen's headers (years named), every parcel and owner, and the whole note. */
export function exportRow(r: RecommendationListRow): Record<string, string | number | null> {
  const y = r.assessmentYear;
  return {
    'Work Order': r.workOrder, 'Auto Rec': r.recommendation, 'Rep Rec': r.decision, 'Rep Rec Reason': r.decisionReason, 'Rep Rec By': r.decidedBy,
    'Rep Rec Differs': r.decisionDiffers ? 'Yes' : 'No', 'Tier': r.tier, 'Taxpayer Name': r.taxpayerName, 'Entity Name': r.entityName,
    'Property Name': r.displayName, 'Property Name Source': r.nameSource, 'Property Type': r.displayType, 'Secondary Type': r.displaySecondaryType, 'Type Source': r.typeSource,
    'Class': r.classLabel, 'Sub-class': r.subClass, 'Parcels': r.allParcelNumbers, 'Parcel Count': r.memberCount, 'Card': r.cardUrl,
    'All Owners': r.members.map((m) => m.owner).join('; '), 'All Entities': r.members.map((m) => m.entity).join('; '),
    'Address': r.address, 'Neighborhood': r.neighborhood,
    'Built': r.yearBuilt, 'Effective Year': r.effectiveYear, 'Acres': r.acres, 'Size': r.denominator, 'Unit': r.unitLabel || null,
    [`${y} AV`]: r.currentAV, [`${y} AV per Unit`]: r.avPerUnit, [`${y - 1} AV (as determined)`]: r.priorAV, 'Change': r.changePct,
    'Ask': r.ask, 'Savings at Ask': r.savingsAtAsk, 'Tax at Issue': r.taxAtIssue, 'Likelihood': r.likelihood, 'Expected Savings': r.expectedSavings,
    'Type Group': r.typeGroup, 'Exempt': r.exempt ? 'Yes' : 'No', 'Already Appealed': r.alreadyAppealed ? 'Yes' : 'No', 'Representative on Record': r.existingRep,
    'Rep Notes': r.note, 'Rule Version': r.ruleVersion,
    'Appeal Rec Note': r.recNote.text, 'Note Origin': r.recNote.origin,
    [`${y - 1} Appeal`]: r.priorAppeal?.text ?? null, [`${y - 1} Appeal Source`]: r.priorAppeal?.source ?? null,
    [`${y - 1} Appeal Document`]: r.priorAppeal?.document?.title ?? null, [`${y - 1} Appeal Document Link`]: r.priorAppeal?.document?.url ?? null,
    [`${y} Board`]: r.currentBoard ? (r.currentBoard.code === 'not-appealed' ? 'No board record' : r.currentBoard.text) : null,
  };
}

/** The latest assessment year with current recommendations, or null when there are none. */
async function latestYear(rv: RunView): Promise<number | null> {
  const res = await rv.RunView<Pick<ViewRow, 'AssessmentYear'>>({
    EntityName: APPEAL_RECOMMENDATION_LIST_ENTITY, Fields: ['AssessmentYear'], OrderBy: 'AssessmentYear DESC', MaxRows: 1, ResultType: 'simple',
  });
  if (!res.Success) throw new Error(`Appeal Recommendation: ${APPEAL_RECOMMENDATION_LIST_ENTITY} query failed: ${res.ErrorMessage ?? 'unknown error'}`);
  const first = (res.Results ?? [])[0];
  return first ? Number(first.AssessmentYear) : null;
}

/**
 * One year of the view: the named year, else the latest. Reading one year keeps the read under its cap when two years
 * are current (each is about 10,300 rows). Throws on a failed or capped read.
 */
export async function fetchRecommendationList(rv: RunView, year?: number): Promise<{ year: number | null; rows: RecommendationListRow[] }> {
  const y = year != null ? Math.trunc(year) : await latestYear(rv);
  if (y == null) return { year: null, rows: [] };
  const res = await rv.RunView<ViewRow>({
    EntityName: APPEAL_RECOMMENDATION_LIST_ENTITY, ExtraFilter: `AssessmentYear = ${y}`, MaxRows: LIST_MAX_ROWS, ResultType: 'simple',
  });
  const rows = reasoningRows(APPEAL_RECOMMENDATION_LIST_ENTITY, res, LIST_MAX_ROWS) as ViewRow[];
  return { year: y, rows: rows.filter((r) => Number(r.AssessmentYear) === y).map(toListRow) };
}

/**
 * Saves the practitioner's note on one subject, keyed the way the recommendation loader keys it (a confirmed property by
 * its PropertyID; a parcel or provisional group by its lead ParcelID), so the note survives every rebuild. An empty note
 * deletes the saved one. Throws with the server's message when a save or delete fails.
 */
export async function saveNote(provider: IMetadataProvider, r: RecommendationListRow, text: string): Promise<{ noteId: string | null; note: string | null }> {
  const note = text.trim();
  const entity = await provider.GetEntityObject<indianataxAppealRecommendationNoteEntity>(APPEAL_RECOMMENDATION_NOTES_ENTITY, provider.CurrentUser);
  const noteId = r.noteId ?? (await existingId(provider, APPEAL_RECOMMENDATION_NOTES_ENTITY, r));
  if (noteId) {
    if (!(await entity.Load(noteId))) throw new Error(`Appeal Recommendation: note ${noteId} could not be loaded`);
    if (!note) {
      if (!(await entity.Delete())) throw new Error(`Appeal Recommendation: the note was not deleted: ${entity.LatestResult?.CompleteMessage ?? 'unknown error'}`);
      return { noteId: null, note: null };
    }
  } else {
    if (!note) return { noteId: null, note: null };
    entity.NewRecord();
    entity.SubjectKind = r.subjectKind;
    entity.ParcelID = r.subjectKind === 'Property' ? null : r.subjectParcelId;
    entity.PropertyID = r.subjectKind === 'Property' ? r.propertyId : null;
    entity.AssessmentYear = r.assessmentYear;
  }
  // the members the note is written for, refreshed on every save, so a later regroup can be seen (final review I3)
  entity.MemberParcelIDs = r.allParcelNumbers || null;
  entity.Note = note;
  if (!(await entity.Save())) throw new Error(`Appeal Recommendation: the note was not saved: ${entity.LatestResult?.CompleteMessage ?? 'unknown error'}`);
  return { noteId: entity.ID, note };
}

/** How many of the rows given carry a Rep Rec. */
export function progress(rows: RecommendationListRow[]): { decided: number; total: number } {
  return { decided: rows.filter((r) => r.decision != null).length, total: rows.length };
}

/** The row after currentId in the list given (the rows on screen, in screen order); null at the end or when not found. */
export function nextRow(rows: RecommendationListRow[], currentId: string): RecommendationListRow | null {
  const i = rows.findIndex((r) => r.id === currentId);
  return i >= 0 && i + 1 < rows.length ? rows[i + 1] : null;
}

/** The SQL key of a subject, as the loader keys it (GUID-checked: it is interpolated into a filter). */
function subjectKeyFilter(r: RecommendationListRow): string {
  const id = r.subjectKind === 'Property' ? r.propertyId : r.subjectParcelId;
  if (!id || !GUID_RE.test(id)) throw new Error(`Appeal Recommendation: '${String(id).slice(0, 40)}' is not a subject ID`);
  const col = r.subjectKind === 'Property' ? 'PropertyID' : 'ParcelID';
  return `SubjectKind = '${r.subjectKind === 'Property' ? 'Property' : 'Parcel'}' AND ${col} = '${id}' AND AssessmentYear = ${Math.trunc(r.assessmentYear)}`;
}
const GUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

/** The ID of the subject's existing row in a keyed table, so a second rep updates it instead of colliding (revision 1, B5). */
async function existingId(provider: IMetadataProvider, entityName: string, r: RecommendationListRow): Promise<string | null> {
  const res = await RunView.FromMetadataProvider(provider).RunView<{ ID: string }>({
    EntityName: entityName, Fields: ['ID'], ExtraFilter: subjectKeyFilter(r), MaxRows: 2, ResultType: 'simple',
  });
  if (!res.Success) throw new Error(`Appeal Recommendation: ${entityName} lookup failed: ${res.ErrorMessage ?? 'unknown error'}`);
  return res.Results?.[0]?.ID ?? null;
}

/**
 * Saves the practitioner's Rep Rec on one subject, keyed like the loader keys it, with the Auto Rec and rule version it
 * was made against and who made it. Updates the subject's existing row when there is one. Throws with the server's message.
 */
export interface SavedDecision {
  decisionId: string; decision: RepRec;
  /** The call this save replaced, read from the stored row (not the screen's copy, which may be stale); null when there was none. */
  previous: { decision: RepRec; reason: string | null } | null;
}

export async function saveDecision(provider: IMetadataProvider, r: RecommendationListRow, decision: RepRec, reason: RepRecReason | null): Promise<SavedDecision> {
  const entity = await provider.GetEntityObject<indianataxAppealRecommendationDecisionEntity>(APPEAL_RECOMMENDATION_DECISIONS_ENTITY, provider.CurrentUser);
  const id = r.decisionId ?? (await existingId(provider, APPEAL_RECOMMENDATION_DECISIONS_ENTITY, r));
  let previous: SavedDecision['previous'] = null;
  if (id) {
    if (!(await entity.Load(id))) throw new Error(`Appeal Recommendation: Rep Rec ${id} could not be loaded`);
    previous = entity.Decision ? { decision: entity.Decision, reason: entity.ReasonCode ?? null } : null;
  } else {
    entity.NewRecord();
    entity.SubjectKind = r.subjectKind;
    entity.ParcelID = r.subjectKind === 'Property' ? null : r.subjectParcelId;
    entity.PropertyID = r.subjectKind === 'Property' ? r.propertyId : null;
    entity.AssessmentYear = r.assessmentYear;
  }
  entity.Decision = decision;
  entity.ReasonCode = reason;
  entity.RuleVerdictAtDecision = r.verdict;
  entity.RuleVersionAtDecision = r.ruleVersion;
  entity.DecidedByUserID = provider.CurrentUser?.ID ?? null;
  if (!(await entity.Save())) throw new Error(`Appeal Recommendation: the Rep Rec was not saved: ${entity.LatestResult?.CompleteMessage ?? 'unknown error'}`);
  return { decisionId: entity.ID, decision, previous };
}

export interface BulkResult { saved: number; skipped: number; failed: Array<{ id: string; message: string }>; cancelled: boolean;
  /** Each saved row and its Rep Rec ID, so the screen can patch its rows without a reload. */
  savedRows: Array<{ id: string; decisionId: string }>; }

/**
 * One Rep Rec for every row given (the rows in view), one save at a time so a failure stops nothing else. Rows already
 * decided are skipped unless overwrite. A bulk call records no reason (plan revision 1). onProgress(done, total) after
 * each row; shouldCancel() is asked before each save.
 */
export async function bulkDecision(provider: IMetadataProvider, rows: RecommendationListRow[], decision: RepRec, overwrite: boolean,
  onProgress: (done: number, total: number) => void = () => undefined, shouldCancel: () => boolean = () => false): Promise<BulkResult> {
  const out: BulkResult = { saved: 0, skipped: 0, failed: [], cancelled: false, savedRows: [] };
  for (let i = 0; i < rows.length; i++) {
    const r = rows[i];
    if (r.decision != null && !overwrite) { out.skipped++; onProgress(i + 1, rows.length); continue; }
    if (shouldCancel()) { out.cancelled = true; break; }
    try {
      // the screen's copy may be stale: a call another rep made since the list was loaded is skipped, not replaced (final review I4)
      const stored = r.decisionId ?? (await existingId(provider, APPEAL_RECOMMENDATION_DECISIONS_ENTITY, r));
      if (stored && !overwrite) { out.skipped++; onProgress(i + 1, rows.length); continue; }
      const d = await saveDecision(provider, { ...r, decisionId: stored }, decision, null);
      out.saved++; out.savedRows.push({ id: r.id, decisionId: d.decisionId });
    } catch (e) { out.failed.push({ id: r.id, message: e instanceof Error ? e.message : String(e) }); }
    onProgress(i + 1, rows.length);
  }
  return out;
}

/** Removes a Rep Rec (undo of a first call). Throws with the server's message. */
export async function deleteDecision(provider: IMetadataProvider, decisionId: string): Promise<void> {
  const entity = await provider.GetEntityObject<indianataxAppealRecommendationDecisionEntity>(APPEAL_RECOMMENDATION_DECISIONS_ENTITY, provider.CurrentUser);
  if (!(await entity.Load(decisionId))) throw new Error(`Appeal Recommendation: Rep Rec ${decisionId} could not be loaded`);
  if (!(await entity.Delete())) throw new Error(`Appeal Recommendation: the Rep Rec was not removed: ${entity.LatestResult?.CompleteMessage ?? 'unknown error'}`);
}
