/**
 * @fileoverview Appeal Rec Notes on the Appeal Recommendation screen (appeal review part 3; spec
 * Indiana_Tax_Expert/docs/superpowers/specs/2026-10-03-appeal-review-workflow-design.md §9.7): read one note with the
 * facts it was built from, save a rep's edit (Origin edited, by the current user, the draft kept), revert to the draft,
 * and redraft through the AppealRecNotes.Redraft remote operation. The writing model's draft is checked on the server;
 * nothing here calls a model.
 */
import { RunView } from '@memberjunction/core';
import type { IMetadataProvider } from '@memberjunction/core';
import { AppealRecNotesRedraftOperation } from '@memberjunction/core-entities';
import type { AppealRecNotesRedraftOutput } from '@memberjunction/core-entities';
import type { indianataxAppealRecNoteEntity } from 'mj_generatedentities';

export const REC_NOTES_ENTITY = 'Appeal Rec Notes';
export type RecNoteOrigin = 'drafted' | 'template' | 'edited';

/** A source document a fact cites: the board batch, the record card, the county list. */
export interface RecNoteDocument { id: string; title: string; url: string | null }
/** One fact the note was built from, as the drawer lists it, with its documents: never its numeric values. */
export interface RecNoteFact { id: string; kind: string; text: string; documents: RecNoteDocument[] }
export interface RecNoteDetail {
  id: string; text: string; origin: RecNoteOrigin; draftText: string | null; draftOrigin: 'drafted' | 'template' | null;
  factsChanged: boolean; editedBy: string | null; items: RecNoteFact[];
}

const GUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
type StoredFact = { id: string; kind: string; text: string; sourceDocumentIds?: string[] };

function storedFacts(raw: string | null): StoredFact[] {
  try { return (JSON.parse(raw ?? '{}') as { items?: StoredFact[] }).items ?? []; } catch { return []; }
}

/** The facts' documents in one read; an ID that is not a GUID is never put in the filter. */
async function documentsFor(p: IMetadataProvider, facts: StoredFact[]): Promise<Map<string, RecNoteDocument>> {
  const ids = [...new Set(facts.flatMap((f) => f.sourceDocumentIds ?? []).filter((id) => GUID.test(id) || /^[A-Za-z0-9-]+$/.test(id)))];
  if (!ids.length) return new Map();
  const r = await RunView.FromMetadataProvider(p).RunView<{ ID: string; Title: string | null; SourceURL: string | null }>(
    { EntityName: 'Source Documents', ExtraFilter: `ID IN (${ids.map((i) => `'${i}'`).join(', ')})`, Fields: ['ID', 'Title', 'SourceURL'], MaxRows: 500, ResultType: 'simple' });
  if (!r.Success) return new Map();
  return new Map(r.Results.map((d) => [d.ID.toUpperCase(), { id: d.ID, title: d.Title ?? 'Source document', url: d.SourceURL }]));
}

async function detailOf(p: IMetadataProvider, e: indianataxAppealRecNoteEntity): Promise<RecNoteDetail> {
  const facts = storedFacts(e.FactSheet);
  const docs = await documentsFor(p, facts);
  return { id: e.ID, text: e.NoteText, origin: e.Origin, draftText: e.DraftText, draftOrigin: e.DraftOrigin, factsChanged: !!e.FactsChangedSinceEdit,
    editedBy: e.EditedByUser ?? null,
    items: facts.map((f) => ({ id: f.id, kind: f.kind, text: f.text, documents: (f.sourceDocumentIds ?? []).map((d) => docs.get(d.toUpperCase())).filter((d): d is RecNoteDocument => !!d) })) };
}

async function entityFor(p: IMetadataProvider, id: string): Promise<indianataxAppealRecNoteEntity | null> {
  const e = await p.GetEntityObject<indianataxAppealRecNoteEntity>(REC_NOTES_ENTITY, p.CurrentUser);
  return (await e.Load(id)) ? e : null;
}

async function saveOrThrow(p: IMetadataProvider, e: indianataxAppealRecNoteEntity): Promise<RecNoteDetail> {
  if (!(await e.Save())) throw new Error(`Appeal Rec Note: save failed: ${e.LatestResult?.CompleteMessage ?? 'unknown error'}`);
  return detailOf(p, e);
}

export async function loadRecNote(p: IMetadataProvider, id: string): Promise<RecNoteDetail | null> {
  const e = await entityFor(p, id);
  return e ? detailOf(p, e) : null;
}

/** The note written for a recommendation (a redraft can create one), or null. */
export async function findRecNoteId(p: IMetadataProvider, recommendationId: string): Promise<string | null> {
  if (!GUID.test(recommendationId)) return null;
  const r = await RunView.FromMetadataProvider(p).RunView<{ ID: string }>(
    { EntityName: REC_NOTES_ENTITY, ExtraFilter: `AppealRecommendationID='${recommendationId}'`, Fields: ['ID'], MaxRows: 1, ResultType: 'simple' });
  return r.Success ? (r.Results[0]?.ID ?? null) : null;
}

/** The rep's own words: Origin edited, by the current user; the machine draft stays in DraftText for Revert. */
export async function saveRecNoteEdit(p: IMetadataProvider, id: string, text: string): Promise<RecNoteDetail> {
  const t = text.trim();
  if (!t) throw new Error('Appeal Rec Note: an empty note cannot be saved; use Revert to restore the draft');
  const e = await entityFor(p, id);
  if (!e) throw new Error(`Appeal Rec Note ${id} could not be loaded`);
  e.NoteText = t; e.Origin = 'edited'; e.EditedByUserID = p.CurrentUser.ID; e.FactsChangedSinceEdit = false;
  return saveOrThrow(p, e);
}

/** Back to the machine draft (drafted or template), clearing the edit marks. */
export async function revertRecNote(p: IMetadataProvider, id: string): Promise<RecNoteDetail> {
  const e = await entityFor(p, id);
  if (!e) throw new Error(`Appeal Rec Note ${id} could not be loaded`);
  if (!e.DraftText) throw new Error('Appeal Rec Note: there is no draft to revert to');
  e.NoteText = e.DraftText; e.Origin = e.DraftOrigin ?? 'drafted'; e.EditedByUserID = null; e.FactsChangedSinceEdit = false;
  return saveOrThrow(p, e);
}

/** One model call on the server, with an optional instruction; the server's checker governs the result. */
export async function redraftRecNote(p: IMetadataProvider, recommendationId: string, instruction: string | null): Promise<AppealRecNotesRedraftOutput> {
  const r = await new AppealRecNotesRedraftOperation().Execute({ recommendationId, ...(instruction?.trim() ? { instruction: instruction.trim() } : {}) }, { provider: p });
  if (!r.Success || !r.Output) throw new Error(`Appeal Rec Note: redraft failed: ${r.ErrorMessage ?? 'unknown error'}`);
  return r.Output;
}
