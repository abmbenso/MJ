import { describe, it, expect, vi } from 'vitest';
import { loadRecNote, saveRecNoteEdit, revertRecNote, findRecNoteId, REC_NOTES_ENTITY } from '../AppealRecommendations/appeal-rec-note';

const sheet = JSON.stringify({ items: [
  { id: 'verdict', kind: 'verdict', text: 'Auto Rec Yes', values: [], sourceDocumentIds: [] },
  { id: 'support:S7', kind: 'support', text: 'Boards lowered 3 like properties', values: [3], sourceDocumentIds: ['D1'] }] });
const entity = (over: Record<string, unknown> = {}) => ({ ID: 'N1', NoteText: 'Yes — draft.', Origin: 'drafted', DraftText: 'Yes — draft.', DraftOrigin: 'drafted',
  FactsChangedSinceEdit: false, EditedByUserID: null as string | null, EditedByUser: null as string | null, FactSheet: sheet,
  Load: vi.fn().mockResolvedValue(true), Save: vi.fn().mockResolvedValue(true), LatestResult: null as { CompleteMessage: string } | null, ...over });
const docs = [{ ID: 'D1', Title: 'PTABOA Final Determinations - Approvals - June 2026', SourceURL: 'https://example.test/115.pdf' }];
const provider = (e: ReturnType<typeof entity>) => ({ GetEntityObject: vi.fn().mockResolvedValue(e), CurrentUser: { ID: 'U1', Name: 'Abe' },
  RunView: vi.fn(async (p: { EntityName: string; ExtraFilter?: string }) => ({ Success: true, Results: p.EntityName === 'Source Documents' ? docs : [{ ID: 'N9' }] })) });

describe('Appeal Rec Note data (part 3)', () => {
  it('loads the note with its built-from items: ids, kinds, texts and documents, never the numeric values', async () => {
    const p = provider(entity());
    const d = (await loadRecNote(p as never, 'N1'))!;
    expect(p.GetEntityObject.mock.calls[0][0]).toBe(REC_NOTES_ENTITY);
    expect(d.items).toEqual([{ id: 'verdict', kind: 'verdict', text: 'Auto Rec Yes', documents: [] },
      { id: 'support:S7', kind: 'support', text: 'Boards lowered 3 like properties', documents: [{ id: 'D1', title: 'PTABOA Final Determinations - Approvals - June 2026', url: 'https://example.test/115.pdf' }] }]);
    expect(p.RunView.mock.calls[0][0]).toMatchObject({ EntityName: 'Source Documents', ExtraFilter: "ID IN ('D1')", ResultType: 'simple' });
    expect(d).toMatchObject({ id: 'N1', text: 'Yes — draft.', origin: 'drafted', draftText: 'Yes — draft.', factsChanged: false });
  });
  it('finds the note written for a recommendation (after a redraft creates one)', async () => {
    const p = provider(entity());
    expect(await findRecNoteId(p as never, 'A1B2C3D4-0000-4000-8000-000000000001')).toBe('N9');
    expect(p.RunView.mock.calls[0][0]).toMatchObject({ EntityName: REC_NOTES_ENTITY, ExtraFilter: "AppealRecommendationID='A1B2C3D4-0000-4000-8000-000000000001'", MaxRows: 1 });
  });
  it('a note that cannot be loaded is null, not a throw', async () => {
    expect(await loadRecNote(provider(entity({ Load: vi.fn().mockResolvedValue(false) })) as never, 'N1')).toBeNull();
  });
  it('an edit marks the note edited, by the current user, keeps the draft and clears the facts-changed flag', async () => {
    const e = entity({ FactsChangedSinceEdit: true });
    await saveRecNoteEdit(provider(e) as never, 'N1', '  Yes — my words.  ');
    expect(e).toMatchObject({ NoteText: 'Yes — my words.', Origin: 'edited', EditedByUserID: 'U1', DraftText: 'Yes — draft.', FactsChangedSinceEdit: false });
  });
  it('an empty edit is refused', async () => {
    await expect(saveRecNoteEdit(provider(entity()) as never, 'N1', '   ')).rejects.toThrow(/empty/);
  });
  it('revert restores the draft and clears the edit marks', async () => {
    const e = entity({ NoteText: 'Yes — my words.', Origin: 'edited', EditedByUserID: 'U1', FactsChangedSinceEdit: true });
    await revertRecNote(provider(e) as never, 'N1');
    expect(e).toMatchObject({ NoteText: 'Yes — draft.', Origin: 'drafted', EditedByUserID: null, FactsChangedSinceEdit: false });
  });
  it('reverting to a template draft restores Origin "template"', async () => {
    const e = entity({ NoteText: 'Yes — my words.', Origin: 'edited', EditedByUserID: 'U1', DraftText: 'Yes — templ.', DraftOrigin: 'template' });
    await revertRecNote(provider(e) as never, 'N1');
    expect(e).toMatchObject({ NoteText: 'Yes — templ.', Origin: 'template' });
  });
  it('a failed save throws with the complete message, never silently', async () => {
    const e = entity({ Save: vi.fn().mockResolvedValue(false), LatestResult: { CompleteMessage: 'denied' } });
    await expect(saveRecNoteEdit(provider(e) as never, 'N1', 'Yes — x.')).rejects.toThrow(/denied/);
  });
});
