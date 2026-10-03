/**
 * @fileoverview The reasoning behind an appeal recommendation, for the screens (Indiana_Tax_Expert
 * docs/superpowers/specs/2026-10-02-appeal-triage-design.md §2 and the screens design of 2026-10-01, step 2):
 * the eleven signals with what each read, the graded support and the separate weight against, the ask, and the
 * economics with every factor shown. Everything is READ from the stored rows (AppealRecommendation, its signals and
 * member parcels, AppealTriage and its lines); nothing is recomputed here except a member parcel's share of a
 * property-level dollar figure (figure x AllocationShare) and the work order of the list.
 *
 * Pure builders + thin fetchers, as property-search-appeal-layers.ts: the components keep no query code of their own.
 * MemberJunction guide followed: guides/DASHBOARD_BEST_PRACTICES.md -- "Batch Queries with RunViews", "ResultType
 * Guidelines" (simple, named Fields), "Load Once, Filter Client-Side" (the triage index), every query names MaxRows.
 *
 * 🚨 SAFETY: read-only. Practitioner only: nothing here is shown to a taxpayer.
 */
import { BOARD_BASES, BoardBasisCode } from '@abmbenso/mj-indiana-tax-core';
import { RunView } from '@memberjunction/core';

type Row = Record<string, unknown>;
interface ViewResult { Success: boolean; ErrorMessage?: string; Results?: Row[]; }

export const APPEAL_RECOMMENDATIONS_ENTITY = 'Appeal Recommendations';
export const APPEAL_RECOMMENDATION_SIGNALS_ENTITY = 'Appeal Recommendation Signals';
export const APPEAL_RECOMMENDATION_PARCELS_ENTITY = 'Appeal Recommendation Parcels';
export const APPEAL_TRIAGES_ENTITY = 'Appeal Triages';
export const APPEAL_TRIAGE_LINES_ENTITY = 'Appeal Triage Lines';
export const APPEAL_RECOMMENDATION_EVIDENCE_ENTITY = 'Appeal Recommendation Evidences';
export const REASONING_SOURCE_DOCUMENTS_ENTITY = 'Source Documents';
export const REASONING_PARCELS_ENTITY = 'Parcels';

/** Every MaxRows cap these fetchers query with; the query and its truncation tripwire (reasoningRows) read the same constant. */
export const REASONING_MAX_ROWS = {
  /** One parcel belongs to one current recommendation; a handful at most while a rebuild is in flight. */
  parcelMembership: 20,
  recommendation: 5,
  /** Eleven signal rows per recommendation. */
  signals: 50,
  /** Member parcels of one property: the largest group on 2026-10-02 has 9. */
  members: 200,
  memberParcels: 200,
  triage: 5,
  /** At most nine support lines and six against lines. */
  lines: 60,
  /** One recommendation's evidence: ten or so comparables per list, 15 board decisions, and a sales grid per member (the largest group has 9 members). */
  evidence: 1500,
  evidenceDocuments: 1500,
  /** The year's current recommendations: 10,307 on 2026-10-02 (Marion commercial and industrial). */
  indexRecommendations: 30000,
  /** Their member-parcel rows: 11,094 on 2026-10-02. */
  indexMembers: 40000,
  indexTriage: 30000,
} as const;

/** The rows of one query, or a throw: a failed or truncated read must never render as "no recommendation". */
export function reasoningRows(entity: string, r: ViewResult, maxRows: number): Row[] {
  if (!r.Success) throw new Error(`Appeal reasoning: ${entity} query failed: ${r.ErrorMessage ?? 'unknown error'}`);
  const rows = r.Results ?? [];
  if (rows.length >= maxRows) throw new Error(`Appeal reasoning: ${entity} returned ${rows.length} rows — at or over its MaxRows cap (${maxRows}); results may be truncated`);
  return rows;
}

const SIGNAL_ORDER = ['S1', 'S2', 'S3', 'S4', 'S5', 'S6', 'S7', 'S8', 'S9', 'S10', 'S11'] as const;
const SIGNAL_LABEL: Record<string, string> = {
  S1: 'Comparable assessments, neighborhood', S2: 'Comparable assessments, county', S3: 'Comparable sales, unadjusted', S4: 'Comparable sales, adjusted',
  S5: 'Income approach', S6: 'Increase over 5% (burden shift)', S7: 'Board decisions on like property', S8: 'Out of line with peers', S9: 'Class threshold',
  S10: 'Own sale', S11: 'Own board value not carried forward',
};
const GROUND_LABEL: Record<string, string> = {
  ASSESS: 'Comparable assessments', SALES: 'Comparable sales', INCOME: 'Income', BOARD: 'Board decisions on like property', THRESHOLD: 'Class threshold',
  OWNSALE: 'Own sale', OWNBOARD: 'Own board value not carried forward', INCREASE: 'Increase over 5% (burden shift)', PEERS: 'Out of line with peers',
};
const AGAINST_LABEL: Record<string, string> = {
  'OWN-SALE-AT-OR-ABOVE': 'Own sale at or above the assessed value', 'NEW-IMPROVEMENT': 'Possible new improvement', 'BOARD-SUSTAINED': 'Board last determined a value near the assessment',
  'ASSESS-ABOVE': 'Comparable assessments point above', 'SALES-ABOVE': 'Comparable sales point above', 'BOARD-ABOVE': 'Board decisions on like property point above',
};
const RESULT_TEXT: Record<string, ReasoningSignal['result']> = { Yes: 'Supports', No: 'Does not support', NA: 'Not available', Contrary: 'Points the other way' };
const NA_REASON_TEXT: Record<string, string> = {
  'comps-below-minimum': 'Fewer comparables than the rule needs', 'comps-not-run': 'No comparable set has been run', 'no-threshold': 'No class threshold is set',
  'no-pro-forma': 'No income pro forma on record', 'no-sale': 'No sale on record', 'outside-window': 'The sale is outside the 24-month window',
  'no-own-determination': 'No board determination of its own in the last two years', 'possible-new-improvement': 'Possible new improvement: the increase may be new construction',
  'decisions-below-minimum': 'Fewer board decisions than the rule needs', 'no-denominator': 'No size or unit count on record to compare on',
  'no-indication': 'The comparables give no indication', 'price-withheld': 'The sale price is withheld', 'no-peers': 'Too few peers to compare with',
};
const ASK_BASIS_TEXT: Record<string, string> = {
  'lowest-supported': 'The second lowest supporting indication at or above half the assessed value (the lowest when there is only one).',
  'prior-year-floor': 'The prior-year value: the increase flag is set and an indication supports the prior value.',
  'ask-floor': 'Half the assessed value: every supporting indication lies below that, and reductions rarely go deeper.',
  'own-sale-cap': 'No ask: the property\'s own sale at or above the assessed value stands in the way.',
};
const SALE_EVIDENCE_CAUTION = 'Sale prices are mostly confidential under IC 6-1.1-35-9: for the practitioner\'s own use, not for disclosure.';
const NOT_WORKABLE_TEXT: Record<string, string> = { exempt: 'An exemption is on record for this property', 'already-appealed': 'An appeal is already on file for this year' };

export interface ReasoningSignal {
  code: string; label: string;
  result: 'Supports' | 'Does not support' | 'Not available' | 'Points the other way';
  /** Why the signal could not be read, in words; null unless Not available. */
  reason: string | null;
  indicatedValue: number | null;
  /** Indicated value / assessed value, 4 places; null where the figure is not an indication of this year's value (S6, S8). */
  shareOfAssessment: number | null;
  evidenceCount: number | null;
  note: string;
  /** What the signal read, as the loader stored it (AppealRecommendationEvidence); empty where the signal reads no list. */
  evidence: ReasoningEvidence[];
  /** Set when fewer items are listed than the signal counted (the board-decision pool is stored only in part). */
  evidenceShownNote: string | null;
  /** A handling caution for the listed evidence (sale prices are mostly confidential); null otherwise. */
  evidenceCaution: string | null;
}
/** One item of evidence: a comparable assessment, a comparable sale, a board decision, the own sale or the own determination. */
export interface ReasoningEvidence {
  sortOrder: number; kind: string; label: string | null; parcelId: string | null;
  eventDate: string | null; eventYear: number | null;
  amount: number | null; denominator: number | null; perUnit: number | null; adjustedPerUnit: number | null; unit: string | null;
  /** Board decisions only: within the similarity test (size and vintage) of the subject. */
  isSimilar: boolean | null;
  note: string | null; sourceUrl: string | null;
  /** Board decisions read from a Marion PTABOA agenda: the bases the note states, in order (core BOARD_BASES labels); [] otherwise. */
  bases: Array<{ code: string; label: string }>;
  /** The board's own reason, without the agenda boilerplate; null where the item is not an agenda decision. */
  basisText: string | null;
}
/** The bases of the board reductions listed under S7, counted (Appeal Triage Plan 2, spec §16). Informational only. */
export interface WhatHasWorked {
  /** Board decisions listed; how many carry an agenda note; how many of those state no basis. */
  decisions: number; withNote: number; noneStated: number;
  /** Each basis with the number of listed decisions stating it, most first; where the tool holds that kind of evidence. */
  bases: Array<{ code: string; label: string; count: number; where: string; signals: string[] }>;
}
export interface ReasoningLine { code: string; label: string; grade: number; tested: boolean; sourceSignal: string | null; indicatedValue: number | null; shareOfAssessment: number | null; thinSimilarity: boolean; belowBand: boolean; note: string; }
export interface ReasoningMember { parcelId: string; parcelNumber: string | null; address: string | null; assessedValue: number | null; share: number | null; ask: number | null; savingsAtAsk: number | null; isThisParcel: boolean; }
export interface ReasoningEconomics {
  taxAtIssue: number | null; achievedShare: number | null; likelihoodDecided: number | null; likelihoodSoFar: number | null;
  expectedSavingsBase: number | null; expectedSavingsLow: number | null; issueValue: number | null; issueBasis: string | null;
  triageRank: number | null; workableRank: number | null; notWorkableReason: string | null; notWorkableText: string | null;
  thisParcelTaxAtIssue: number | null; thisParcelExpectedBase: number | null;
}
export interface AppealReasoning {
  recommendationId: string;
  verdict: string; notAvailableReason: string | null; confidenceTier: string | null; valueSignalCount: number | null;
  ruleVersion: string; triageVersion: string | null; generatedAt: string; assessmentYear: number | null;
  assessedValue: number | null; priorValue: number | null; unitOfComparison: string | null; groupingStatus: string | null; memberCount: number;
  askValue: number | null; floorValue: number | null; askBasis: string | null; askBasisText: string | null; savingsAtAsk: number | null; savingsAtFloor: number | null;
  thisParcel: { share: number | null; assessedValue: number | null; ask: number | null; savingsAtAsk: number | null };
  members: ReasoningMember[];
  signals: ReasoningSignal[];
  support: ReasoningLine[]; against: ReasoningLine[];
  strength: number | null; strengthMax: number | null; testedStrength: number | null; againstScore: number | null; againstLevel: string | null; boardSimilarCount: number | null;
  economics: ReasoningEconomics | null;
  /** What the board accepted on the like property listed under S7; null when none is listed. */
  whatHasWorked: WhatHasWorked | null;
  flags: string[];
}

const num = (v: unknown): number | null => (v == null || v === '' ? null : Number(v));
const str = (v: unknown): string | null => (v == null ? null : String(v));
const up = (v: unknown): string => String(v ?? '').toUpperCase();
const round2 = (n: number): number => Math.round(n * 100) / 100;
const round4 = (n: number): number => Math.round(n * 10000) / 10000;

/** One recommendation's rows -> what the panel shows. Throws when the rows do not belong together. */
export function buildReasoning(parcelID: string, rec: Row, signalRows: Row[], memberRows: Row[], parcelRows: Row[], triage: Row | null, lineRows: Row[],
  evidenceRows: Row[] = [], documentRows: Row[] = []): AppealReasoning {
  const av = num(rec['CurrentAV']);
  const me = memberRows.find((m) => up(m['ParcelID']) === up(parcelID));
  if (!me) throw new Error(`Appeal reasoning: parcel ${parcelID} is not a member of recommendation ${String(rec['ID'])}`);
  const byCode = new Map(signalRows.map((s) => [String(s['SignalCode']), s]));
  if (signalRows.length !== SIGNAL_ORDER.length || SIGNAL_ORDER.some((c) => !byCode.has(c))) {
    throw new Error(`Appeal reasoning: recommendation ${String(rec['ID'])} has ${signalRows.length} signal rows; 11 signals (S1-S11) are expected`);
  }
  const urlByDoc = new Map(documentRows.map((d) => [up(d['ID']), str(d['SourceURL'])]));
  const evidenceBySignal = new Map<string, ReasoningEvidence[]>();
  for (const e of evidenceRows) {
    const code = String(e['SignalCode']);
    const item: ReasoningEvidence = {
      sortOrder: Number(e['SortOrder']), kind: String(e['Kind']), label: str(e['Label']), parcelId: str(e['ParcelID']),
      eventDate: e['EventDate'] == null ? null : (e['EventDate'] instanceof Date ? e['EventDate'].toISOString() : String(e['EventDate'])).slice(0, 10),
      eventYear: num(e['EventYear']), amount: num(e['Amount']), denominator: num(e['Denominator']), perUnit: num(e['PerUnit']), adjustedPerUnit: num(e['AdjustedPerUnit']),
      unit: str(e['UnitOfComparison']), isSimilar: e['IsSimilar'] == null ? null : !!e['IsSimilar'], note: str(e['Note']),
      sourceUrl: e['SourceDocumentID'] == null ? null : urlByDoc.get(up(e['SourceDocumentID'])) ?? null,
      bases: basesOf(str(e['BasisCodes'])), basisText: str(e['BasisText']),
    };
    evidenceBySignal.set(code, [...(evidenceBySignal.get(code) ?? []), item]);
  }
  for (const list of evidenceBySignal.values()) list.sort((a, b) => a.sortOrder - b.sortOrder);
  const signals: ReasoningSignal[] = SIGNAL_ORDER.map((c) => {
    const s = byCode.get(c) as Row;
    const supports = String(s['Supports']);
    const v = num(s['IndicatedValue']);
    const naReason = str(s['NAReason']);
    return {
      code: c, label: SIGNAL_LABEL[c], result: RESULT_TEXT[supports] ?? 'Not available',
      reason: supports === 'NA' ? (naReason ? NA_REASON_TEXT[naReason] ?? naReason.replace(/-/g, ' ') : null) : null,
      indicatedValue: c === 'S6' || c === 'S8' ? null : v,
      shareOfAssessment: c !== 'S6' && c !== 'S8' && v != null && av != null && av > 0 ? round4(v / av) : null,
      evidenceCount: num(s['EvidenceCount']), note: String(s['EvidenceNote'] ?? ''),
      evidence: evidenceBySignal.get(c) ?? [],
      evidenceShownNote: shownNote(c, evidenceBySignal.get(c) ?? [], num(s['EvidenceCount'])),
      evidenceCaution: (evidenceBySignal.get(c) ?? []).some((e) => e.kind === 'sale-comp' || e.kind === 'own-sale') ? SALE_EVIDENCE_CAUTION : null,
    };
  });
  const parcelById = new Map(parcelRows.map((p) => [up(p['ID']), p]));
  const members: ReasoningMember[] = memberRows
    .map((m) => {
      const p = parcelById.get(up(m['ParcelID']));
      return { parcelId: String(m['ParcelID']), parcelNumber: p ? str(p['ParcelNumber']) ?? str(p['GISParcelNumber']) : null, address: p ? str(p['Address']) : null,
        assessedValue: num(m['MemberCurrentAV']), share: num(m['AllocationShare']), ask: num(m['AllocatedAsk']), savingsAtAsk: num(m['AllocatedSavingsAtAsk']), isThisParcel: m === me };
    })
    .sort((a, b) => (b.assessedValue ?? 0) - (a.assessedValue ?? 0) || (a.parcelId < b.parcelId ? -1 : 1));
  const toLine = (l: Row): ReasoningLine => {
    const code = String(l['Code']);
    return { code, label: (String(l['Side']) === 'Support' ? GROUND_LABEL[code] : AGAINST_LABEL[code]) ?? code, grade: Number(l['Grade']), tested: !!l['Tested'], sourceSignal: str(l['SourceSignal']),
      indicatedValue: num(l['IndicatedValue']), shareOfAssessment: num(l['RatioToAV']), thinSimilarity: !!l['ThinSimilarity'], belowBand: !!l['BelowBand'], note: String(l['Note'] ?? '') };
  };
  const byGrade = (a: ReasoningLine, b: ReasoningLine): number => b.grade - a.grade || (a.label < b.label ? -1 : a.label > b.label ? 1 : 0);
  const share = num(me['AllocationShare']);
  const part = (v: number | null): number | null => (v == null || share == null ? null : round2(v * share));
  const askBasis = str(rec['AskBasis']);
  const memberCount = memberRows.length;
  const flags: string[] = [];
  const grouping = str(rec['GroupingStatus']);
  if (grouping === 'Provisional') flags.push(`A provisional group of ${memberCount} parcels that sold together; the grouping is not confirmed, and every figure here is for the group.`);
  if (grouping === 'Confirmed' && memberCount > 1) flags.push(`A property of ${memberCount} parcels; every figure here is for the property, and each parcel carries its share.`);
  if (rec['DenominatorIsFallback']) flags.push('The unit of comparison is a fallback (no unit or key count on record), so per-unit comparisons are weaker.');
  if (rec['ExistingRep']) flags.push(`A representative is on record for this property (${String(rec['ExistingRep'])}). A business-development observation; it enters no figure here.`);
  if (rec['Exempt']) flags.push('An exemption is on record for this property.');
  if (rec['AlreadyAppealed']) flags.push('An appeal is already on file for this year.');
  const notWorkable = triage ? str(triage['NotWorkableReason']) : null;
  const tax = triage ? num(triage['TaxAtIssue']) : null;
  const expBase = triage ? num(triage['ExpectedSavingsBase']) : null;
  return {
    recommendationId: String(rec['ID']),
    verdict: String(rec['Verdict']), notAvailableReason: str(rec['NotAvailableReason']), confidenceTier: str(rec['ConfidenceTier']), valueSignalCount: num(rec['ValueSignalCount']),
    ruleVersion: String(rec['MethodologyVersion']), triageVersion: triage ? str(triage['TriageVersion']) : null, generatedAt: String(rec['GeneratedAt']), assessmentYear: num(rec['AssessmentYear']),
    assessedValue: av, priorValue: num(rec['PriorAVAsDetermined']), unitOfComparison: str(rec['UnitOfComparison']), groupingStatus: grouping, memberCount,
    askValue: num(rec['AskValue']), floorValue: num(rec['FloorValue']), askBasis, askBasisText: askBasis ? ASK_BASIS_TEXT[askBasis] ?? askBasis : null,
    savingsAtAsk: num(rec['EstSavingsAtAsk']), savingsAtFloor: num(rec['EstSavingsAtFloor']),
    thisParcel: { share, assessedValue: num(me['MemberCurrentAV']), ask: num(me['AllocatedAsk']), savingsAtAsk: num(me['AllocatedSavingsAtAsk']) },
    members, signals,
    support: lineRows.filter((l) => String(l['Side']) === 'Support').map(toLine).sort(byGrade),
    against: lineRows.filter((l) => String(l['Side']) === 'Against').map(toLine).sort(byGrade),
    strength: triage ? num(triage['StrengthScore']) : null, strengthMax: triage ? num(triage['StrengthMax']) : null, testedStrength: triage ? num(triage['TestedStrength']) : null,
    againstScore: triage ? num(triage['AgainstScore']) : null, againstLevel: triage ? str(triage['AgainstLevel']) : null, boardSimilarCount: triage ? num(triage['BoardSimilarCount']) : null,
    economics: triage ? {
      taxAtIssue: tax, achievedShare: num(triage['AchievedShare']), likelihoodDecided: num(triage['LikelihoodDecided']), likelihoodSoFar: num(triage['LikelihoodSoFar']),
      expectedSavingsBase: expBase, expectedSavingsLow: num(triage['ExpectedSavingsLow']), issueValue: num(triage['IssueValue']), issueBasis: str(triage['IssueBasis']),
      triageRank: num(triage['TriageRank']), workableRank: num(triage['WorkableRank']), notWorkableReason: notWorkable, notWorkableText: notWorkable ? NOT_WORKABLE_TEXT[notWorkable] ?? notWorkable : null,
      thisParcelTaxAtIssue: part(tax), thisParcelExpectedBase: part(expBase),
    } : null,
    whatHasWorked: whatHasWorkedFrom(evidenceBySignal.get('S7') ?? []),
    flags,
  };
}

const BASIS_ORDER = Object.keys(BOARD_BASES);
const isBasisCode = (c: string): c is BoardBasisCode => c in BOARD_BASES;

/** "INCOME,VACANCY" -> labelled bases; NONE and an empty value give []. */
function basesOf(codes: string | null): Array<{ code: string; label: string }> {
  if (!codes) return [];
  return codes.split(',').map((c) => c.trim()).filter((c) => c && c !== 'NONE').map((code) => ({ code, label: isBasisCode(code) ? BOARD_BASES[code].label : code }));
}

/** Counts the bases stated across the listed board decisions; most used first, ties in core's order. */
function whatHasWorkedFrom(decisions: ReasoningEvidence[]): WhatHasWorked | null {
  if (!decisions.length) return null;
  const withNote = decisions.filter((d) => d.basisText != null || d.bases.length > 0);
  const counts = new Map<string, number>();
  for (const d of withNote) for (const b of d.bases) counts.set(b.code, (counts.get(b.code) ?? 0) + 1);
  const bases = [...counts.entries()]
    .map(([code, count]) => {
      const known = isBasisCode(code) ? BOARD_BASES[code] : null;
      return { code, label: known?.label ?? code, count, where: known?.where ?? '', signals: known ? [...known.signals] : [] };
    })
    .sort((a, b) => b.count - a.count || BASIS_ORDER.indexOf(a.code) - BASIS_ORDER.indexOf(b.code));
  return { decisions: decisions.length, withNote: withNote.length, noneStated: withNote.filter((d) => d.bases.length === 0).length, bases };
}

/** "15 of 161 board decisions shown ..." when the signal counted more than is stored; null when the whole list is shown. */
function shownNote(code: string, evidence: ReasoningEvidence[], counted: number | null): string | null {
  if (code !== 'S7' || !evidence.length || counted == null || counted <= evidence.length) return null;
  return `${evidence.length} of ${counted} board decisions shown: the closest in size and vintage first.`;
}

const GUID = /^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$/;

/**
 * Everything the reasoning panel shows for one parcel, or null when the parcel has no current recommendation
 * (outside Marion commercial and industrial, or not evaluated). Two round trips; throws on a failed or truncated query.
 */
/**
 * @param recommendationID  optional: read this recommendation (the Appeal Recommendation screen knows its row); without
 *   it, the parcel's current recommendation -- which is ambiguous once two assessment years are current.
 */
export async function fetchParcelReasoning(rv: RunView, parcelID: string, recommendationID?: string): Promise<AppealReasoning | null> {
  if (!GUID.test(parcelID)) throw new Error(`Appeal reasoning: '${parcelID.slice(0, 40)}' is not a parcel ID`);
  if (recommendationID != null && !GUID.test(recommendationID)) throw new Error(`Appeal reasoning: '${recommendationID.slice(0, 40)}' is not a recommendation ID`);
  const M = REASONING_MAX_ROWS;
  const scope = recommendationID != null ? ` AND AppealRecommendationID = '${recommendationID}'` : '';
  const [memRes] = await rv.RunViews<Row>([
    { EntityName: APPEAL_RECOMMENDATION_PARCELS_ENTITY, Fields: ['AppealRecommendationID'],
      ExtraFilter: `ParcelID = '${parcelID}' AND AppealRecommendationID IN (SELECT ID FROM indiana_tax.AppealRecommendation WHERE IsCurrent = 1)${scope}`,
      MaxRows: M.parcelMembership, ResultType: 'simple' },
  ]);
  const membership = reasoningRows(APPEAL_RECOMMENDATION_PARCELS_ENTITY, memRes, M.parcelMembership);
  if (!membership.length) return null;
  const recId = String(membership[0]['AppealRecommendationID']);
  if (!GUID.test(recId)) throw new Error(`Appeal reasoning: '${recId.slice(0, 40)}' is not a recommendation ID`);
  const [recRes, sigRes, membersRes, parcelsRes, triRes, lineRes, evidRes, docRes] = await rv.RunViews<Row>([
    { EntityName: APPEAL_RECOMMENDATIONS_ENTITY,
      Fields: ['ID', 'AssessmentYear', 'MethodologyVersion', 'CurrentAV', 'PriorAVAsDetermined', 'UnitOfComparison', 'DenominatorIsFallback', 'ValueSignalCount', 'Verdict', 'NotAvailableReason',
        'ConfidenceTier', 'FloorValue', 'AskValue', 'AskBasis', 'EstSavingsAtAsk', 'EstSavingsAtFloor', 'GroupingStatus', 'AlreadyAppealed', 'ExistingRep', 'Exempt', 'GeneratedAt'],
      ExtraFilter: `ID = '${recId}'`, MaxRows: M.recommendation, ResultType: 'simple' },
    { EntityName: APPEAL_RECOMMENDATION_SIGNALS_ENTITY, Fields: ['SignalCode', 'Supports', 'NAReason', 'IndicatedValue', 'IndicatedPerUnit', 'UnitOfComparison', 'EvidenceCount', 'EvidenceNote'],
      ExtraFilter: `AppealRecommendationID = '${recId}'`, MaxRows: M.signals, ResultType: 'simple' },
    { EntityName: APPEAL_RECOMMENDATION_PARCELS_ENTITY, Fields: ['ParcelID', 'MemberCurrentAV', 'AllocationShare', 'AllocatedAsk', 'AllocatedSavingsAtAsk'],
      ExtraFilter: `AppealRecommendationID = '${recId}'`, MaxRows: M.members, ResultType: 'simple' },
    { EntityName: REASONING_PARCELS_ENTITY, Fields: ['ID', 'ParcelNumber', 'GISParcelNumber', 'Address'],
      ExtraFilter: `ID IN (SELECT ParcelID FROM indiana_tax.AppealRecommendationParcel WHERE AppealRecommendationID = '${recId}')`, MaxRows: M.memberParcels, ResultType: 'simple' },
    { EntityName: APPEAL_TRIAGES_ENTITY,
      Fields: ['ID', 'TriageVersion', 'StrengthScore', 'StrengthMax', 'TestedStrength', 'AgainstScore', 'AgainstLevel', 'BoardSimilarCount', 'LikelihoodSoFar', 'LikelihoodDecided', 'IssueValue',
        'IssueBasis', 'TaxAtIssue', 'AchievedShare', 'ExpectedSavingsLow', 'ExpectedSavingsBase', 'TriageRank', 'WorkableRank', 'NotWorkableReason'],
      ExtraFilter: `AppealRecommendationID = '${recId}'`, MaxRows: M.triage, ResultType: 'simple' },
    { EntityName: APPEAL_TRIAGE_LINES_ENTITY, Fields: ['Side', 'Code', 'Grade', 'Tested', 'SourceSignal', 'IndicatedValue', 'RatioToAV', 'ThinSimilarity', 'BelowBand', 'Note'],
      ExtraFilter: `AppealTriageID IN (SELECT ID FROM indiana_tax.AppealTriage WHERE AppealRecommendationID = '${recId}')`, MaxRows: M.lines, ResultType: 'simple' },
    { EntityName: APPEAL_RECOMMENDATION_EVIDENCE_ENTITY,
      Fields: ['SignalCode', 'SortOrder', 'Kind', 'ParcelID', 'Label', 'EventDate', 'EventYear', 'Amount', 'Denominator', 'PerUnit', 'AdjustedPerUnit', 'UnitOfComparison', 'IsSimilar', 'SourceDocumentID', 'Note', 'BasisCodes', 'BasisText'],
      ExtraFilter: `AppealRecommendationID = '${recId}'`, OrderBy: 'SignalCode, SortOrder', MaxRows: M.evidence, ResultType: 'simple' },
    { EntityName: REASONING_SOURCE_DOCUMENTS_ENTITY, Fields: ['ID', 'SourceURL'],
      ExtraFilter: `ID IN (SELECT SourceDocumentID FROM indiana_tax.AppealRecommendationEvidence WHERE AppealRecommendationID = '${recId}' AND SourceDocumentID IS NOT NULL)`,
      MaxRows: M.evidenceDocuments, ResultType: 'simple' },
  ]);
  const recs = reasoningRows(APPEAL_RECOMMENDATIONS_ENTITY, recRes, M.recommendation);
  if (!recs.length) return null;
  const triage = reasoningRows(APPEAL_TRIAGES_ENTITY, triRes, M.triage);
  return buildReasoning(parcelID, recs[0],
    reasoningRows(APPEAL_RECOMMENDATION_SIGNALS_ENTITY, sigRes, M.signals), reasoningRows(APPEAL_RECOMMENDATION_PARCELS_ENTITY, membersRes, M.members),
    reasoningRows(REASONING_PARCELS_ENTITY, parcelsRes, M.memberParcels), triage[0] ?? null, reasoningRows(APPEAL_TRIAGE_LINES_ENTITY, lineRes, M.lines),
    reasoningRows(APPEAL_RECOMMENDATION_EVIDENCE_ENTITY, evidRes, M.evidence), reasoningRows(REASONING_SOURCE_DOCUMENTS_ENTITY, docRes, M.evidenceDocuments));
}

/** The triage figures a list row carries. Dollar figures are this parcel's share of its property's. */
export interface TriageListFields {
  /** 1 = first: Appeal before Consider, then confidence tier, then savings at the ask. Null for No, not-available and not-workable subjects. */
  TriageWorkOrder: number | null;
  TriageStrength: number | null;
  TriageStrengthMax: number | null;
  TriageAgainst: string | null;
  TriageLikelihood: number | null;
  TriageLikelihoodSoFar: number | null;
  TriageTaxAtIssue: number | null;
  TriageExpectedSavings: number | null;
  TriageNotWorkable: string | null;
  TriageMemberCount: number | null;
}
export const EMPTY_TRIAGE_FIELDS: TriageListFields = {
  TriageWorkOrder: null, TriageStrength: null, TriageStrengthMax: null, TriageAgainst: null, TriageLikelihood: null, TriageLikelihoodSoFar: null,
  TriageTaxAtIssue: null, TriageExpectedSavings: null, TriageNotWorkable: null, TriageMemberCount: null,
};

const VERDICT_RANK: Record<string, number> = { Appeal: 0, Consider: 1 };
const TIER_RANK: Record<string, number> = { High: 0, Medium: 1, Low: 2 };

/**
 * parcel ID (upper case) -> its triage list fields. The work order is tier-first because that is what the 2025 record
 * supports (spec §15: the top 500 by Appeal, tier, savings held 89 of 280 reductions and $206M of board-cut value;
 * by expected savings 76 and $186M). It covers Appeal and Consider subjects that can be worked.
 */
export function buildTriageIndex(recRows: Row[], memberRows: Row[], triageRows: Row[]): Map<string, TriageListFields> {
  const triageByRec = new Map(triageRows.map((t) => [up(t['AppealRecommendationID']), t]));
  const ordered = recRows
    .filter((r) => VERDICT_RANK[String(r['Verdict'])] != null && !triageByRec.get(up(r['ID']))?.['NotWorkableReason'])
    .sort((a, b) => VERDICT_RANK[String(a['Verdict'])] - VERDICT_RANK[String(b['Verdict'])]
      || (TIER_RANK[String(a['ConfidenceTier'])] ?? 3) - (TIER_RANK[String(b['ConfidenceTier'])] ?? 3)
      || (num(b['EstSavingsAtAsk']) ?? -1) - (num(a['EstSavingsAtAsk']) ?? -1)
      || (up(a['ID']) < up(b['ID']) ? -1 : 1));
  const place = new Map(ordered.map((r, i) => [up(r['ID']), i + 1]));
  const membersByRec = new Map<string, Row[]>();
  for (const m of memberRows) {
    const k = up(m['AppealRecommendationID']);
    membersByRec.set(k, [...(membersByRec.get(k) ?? []), m]);
  }
  const out = new Map<string, TriageListFields>();
  for (const r of recRows) {
    const id = up(r['ID']);
    const t = triageByRec.get(id);
    const members = membersByRec.get(id) ?? [];
    for (const m of members) {
      const share = num(m['AllocationShare']);
      const part = (v: number | null): number | null => (v == null || share == null ? null : round2(v * share));
      out.set(up(m['ParcelID']), {
        TriageWorkOrder: place.get(id) ?? null,
        TriageStrength: t ? num(t['StrengthScore']) : null, TriageStrengthMax: t ? num(t['StrengthMax']) : null, TriageAgainst: t ? str(t['AgainstLevel']) : null,
        TriageLikelihood: t ? num(t['LikelihoodDecided']) : null, TriageLikelihoodSoFar: t ? num(t['LikelihoodSoFar']) : null,
        TriageTaxAtIssue: t ? part(num(t['TaxAtIssue'])) : null, TriageExpectedSavings: t ? part(num(t['ExpectedSavingsBase'])) : null,
        TriageNotWorkable: t ? str(t['NotWorkableReason']) : null, TriageMemberCount: members.length,
      });
    }
  }
  return out;
}

/** The year's whole triage index in one batch (guide: "Load Once, Filter Client-Side"). Throws on a failed or truncated query. */
export async function fetchTriageIndex(rv: RunView, assessmentYear?: number): Promise<Map<string, TriageListFields>> {
  // Current recommendations exist for one assessment year at a time; a caller that knows the year may name it.
  let scope = 'IsCurrent = 1';
  if (assessmentYear != null) {
    const year = Math.trunc(Number(assessmentYear));
    if (!Number.isFinite(year)) throw new Error('Appeal reasoning: the assessment year for the triage index is not a number');
    scope += ` AND AssessmentYear = ${year}`;
  }
  const M = REASONING_MAX_ROWS;
  const current = `SELECT ID FROM indiana_tax.AppealRecommendation WHERE ${scope}`;
  const [recRes, memRes, triRes] = await rv.RunViews<Row>([
    { EntityName: APPEAL_RECOMMENDATIONS_ENTITY, Fields: ['ID', 'Verdict', 'ConfidenceTier', 'EstSavingsAtAsk'],
      ExtraFilter: scope, MaxRows: M.indexRecommendations, ResultType: 'simple' },
    { EntityName: APPEAL_RECOMMENDATION_PARCELS_ENTITY, Fields: ['AppealRecommendationID', 'ParcelID', 'AllocationShare'],
      ExtraFilter: `AppealRecommendationID IN (${current})`, MaxRows: M.indexMembers, ResultType: 'simple' },
    { EntityName: APPEAL_TRIAGES_ENTITY, Fields: ['AppealRecommendationID', 'StrengthScore', 'StrengthMax', 'AgainstLevel', 'LikelihoodDecided', 'LikelihoodSoFar', 'TaxAtIssue', 'ExpectedSavingsBase', 'NotWorkableReason'],
      ExtraFilter: `AppealRecommendationID IN (${current})`, MaxRows: M.indexTriage, ResultType: 'simple' },
  ]);
  return buildTriageIndex(reasoningRows(APPEAL_RECOMMENDATIONS_ENTITY, recRes, M.indexRecommendations),
    reasoningRows(APPEAL_RECOMMENDATION_PARCELS_ENTITY, memRes, M.indexMembers), reasoningRows(APPEAL_TRIAGES_ENTITY, triRes, M.indexTriage));
}

/** Merge the triage fields onto list rows by parcel ID (any letter case); a parcel with no recommendation gets the empty fields. */
export function applyTriage<T extends { ParcelID: string }>(rows: T[], index: Map<string, TriageListFields>): (T & TriageListFields)[] {
  return rows.map((r) => ({ ...r, ...(index.get(up(r.ParcelID)) ?? EMPTY_TRIAGE_FIELDS) }));
}
