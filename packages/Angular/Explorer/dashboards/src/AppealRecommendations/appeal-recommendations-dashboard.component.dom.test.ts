import type { HeldCardDeps } from './held-card';
import { describe, it, expect, vi, beforeEach } from 'vitest';
import { NO_ERRORS_SCHEMA } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ComponentFixture, TestBed } from '@angular/core/testing';
import { readFileSync } from 'node:fs';
import { Subject } from 'rxjs';
import { IMetadataProvider, RunViewParams, RunViewResult } from '@memberjunction/core';
import { ResourceData, UserInfoEngine } from '@memberjunction/core-entities';
import { NavigationService } from '@memberjunction/ng-shared';
import { MJNotificationService } from '@memberjunction/ng-notifications';
import { AppealRecommendationsDashboardComponent } from './appeal-recommendations-dashboard.component';
import type { RecNoteDetail } from './appeal-rec-note';
import type { RecNoteApi } from './appeal-recommendations-dashboard.component';
import type { RecommendationListRow } from './appeal-recommendation-list';
import { APPEAL_RECOMMENDATION_LIST_ENTITY, APPEAL_RECOMMENDATION_NOTES_ENTITY, LIST_MAX_ROWS } from './appeal-recommendation-list';
import { PREFS_KEY } from './appeal-recommendations-view';
import { MJConfirmService } from '@memberjunction/ng-ui-components';

type Raw = Record<string, unknown>;
// One real view row per case (standalone, confirmed property, provisional group, no denominator, exempt, verdict No).
const fx = JSON.parse(readFileSync(`${process.cwd()}/src/__tests__/fixtures/appeal-recommendation-list-rows.json`, 'utf8')) as { rows: Raw[] };
const statusFx = JSON.parse(readFileSync(`${process.cwd()}/src/__tests__/fixtures/appeal-statuses.json`, 'utf8')) as { rows: Raw[] };

interface State { calls: RunViewParams[]; saved: Raw[]; notes: string[]; deleted: string[]; }

function fakeProvider(state: State): IMetadataProvider {
  const ok = <T>(rows: Raw[]): RunViewResult<T> => ({ Success: true, Results: rows as unknown as T[], RowCount: rows.length, TotalRowCount: rows.length }) as RunViewResult<T>;
  const answer = (p: RunViewParams): Raw[] => {
    state.calls.push(p);
    if (p.EntityName === APPEAL_RECOMMENDATION_LIST_ENTITY) return fx.rows;
    if (p.EntityName === 'Parcel Appeal Statuses') return statusFx.rows;
    if (p.EntityName === 'Parcel Source Documents') {
      const ids = [...(p.ExtraFilter ?? '').matchAll(/'([0-9A-Fa-f-]{36})'/g)].map((m) => m[1]);
      return ids.flatMap((id) => [
        { ID: 'd1-' + id, ParcelID: id, Role: 'Record card', RoleYear: 2026, Title: 'PRC 2026', DocumentDate: '2026-03-01', SourceURL: 'https://example.test/prc.pdf' },
        { ID: 'd2-' + id, ParcelID: id, Role: 'Form 115', RoleYear: 2025, Title: 'Form 115', DocumentDate: null, SourceURL: null },
      ]);
    }
    return [];
  };
  return {
    CurrentUser: { ID: 'u1' },
    async RunView<T>(p: RunViewParams): Promise<RunViewResult<T>> { return ok<T>(answer(p)); },
    async RunViews<T>(ps: RunViewParams[]): Promise<RunViewResult<T>[]> { return ps.map((p) => ok<T>(answer(p))); },
    async GetEntityObject<T>(): Promise<T> {
      const obj: Raw = { ID: 'ROW-' + (state.saved.length + 1), LatestResult: null, NewRecord: (): void => undefined, Load: async (): Promise<boolean> => true };
      obj['Delete'] = async (): Promise<boolean> => { state.deleted.push(String(obj['ID'])); return true; };
      obj['Save'] = async (): Promise<boolean> => { state.saved.push({ ...obj }); return true; };
      return obj as unknown as T;
    },
  } as unknown as IMetadataProvider;
}

interface Harness { fixture: ComponentFixture<AppealRecommendationsDashboardComponent>; c: AppealRecommendationsDashboardComponent; state: State; pushed: Record<string, string | null>[]; }

function mount(queryParams: Record<string, string> = {}): Harness {
  const state: State = { calls: [], saved: [], notes: [], deleted: [] };
  const pushed: Record<string, string | null>[] = [];
  TestBed.configureTestingModule({
    declarations: [AppealRecommendationsDashboardComponent],
    // FormsModule left out, as in the Owner Prospects tests: the stubbed mj-dropdown has no value accessor.
    imports: [CommonModule],
    providers: [
      { provide: NavigationService, useValue: {
        QueryParamChanged$: new Subject(), SetAgentContext: (): void => {}, SetAgentClientTools: (): void => {},
        UpdateActiveTabQueryParams: (p: Record<string, string | null>): void => void pushed.push(p),
        UpdateTabQueryParams: (_t: string, p: Record<string, string | null>): void => void pushed.push(p),
        SwitchToApp: async (): Promise<void> => undefined,
      } },
      { provide: MJNotificationService, useValue: { CreateSimpleNotification: (m: string): void => void state.notes.push(m) } },
      { provide: MJConfirmService, useValue: { Confirm: async (): Promise<boolean> => true } },
    ],
    schemas: [NO_ERRORS_SCHEMA],
  });
  const fixture = TestBed.createComponent(AppealRecommendationsDashboardComponent);
  const c = fixture.componentInstance;
  c.Provider = fakeProvider(state);
  c.Data = new ResourceData({ Configuration: { queryParams } });
  return { fixture, c, state, pushed };
}

async function settle(h: Harness): Promise<void> {
  h.fixture.detectChanges();
  await vi.waitFor(() => expect(h.c.IsLoading).toBe(false));
  h.fixture.detectChanges();
}

const listCalls = (s: State) => s.calls.filter((p) => p.EntityName === APPEAL_RECOMMENDATION_LIST_ENTITY);
const text = (h: Harness) => (h.fixture.nativeElement as HTMLElement).textContent ?? '';

beforeEach(() => {
  TestBed.resetTestingModule();
  vi.restoreAllMocks();
  vi.spyOn(UserInfoEngine.Instance, 'GetSetting').mockReturnValue(undefined);
  vi.spyOn(UserInfoEngine.Instance, 'SetSettingDebounced').mockImplementation(() => undefined);
});

describe('Appeal Recommendation screen', () => {
  it('reads the list once, simple rows with MaxRows, and opens on Yes and Maybe in work order', async () => {
    const h = mount();
    await settle(h);
    // the latest year first, then that year's rows (final review I2)
    expect(listCalls(h.state)).toHaveLength(2);
    expect(listCalls(h.state)[1]).toMatchObject({ ResultType: 'simple', MaxRows: LIST_MAX_ROWS, ExtraFilter: 'AssessmentYear = 2026' });
    expect(h.c.AllRows.length).toBe(6);
    expect(h.c.VisibleRows.map((r) => r.recommendation)).not.toContain('No');
    expect(h.c.VisibleRows.length).toBe(4);   // Yes and Maybe; the exempt subject reads Exempt (2026-10-04)
    expect(h.c.VisibleRows[0].workOrder).toBe(1);
    expect(text(h)).toContain('4 of 6');
  });

  it('a recommendation chip adds the No subjects and is remembered for the account', async () => {
    const h = mount();
    await settle(h);
    h.c.ToggleRecommendation('No');
    expect(h.c.VisibleRows.length).toBe(5);   // Yes, Maybe and No; Exempt has its own chip
    expect(UserInfoEngine.Instance.SetSettingDebounced).toHaveBeenCalledWith(PREFS_KEY, expect.stringContaining('"No"'));
  });

  it('restores saved preferences on load', async () => {
    vi.spyOn(UserInfoEngine.Instance, 'GetSetting').mockImplementation((k: string) => (k === PREFS_KEY ? JSON.stringify({ recommendations: ['No'] }) : undefined));
    const h = mount();
    await settle(h);
    expect(h.c.VisibleRows.map((r) => r.recommendation)).toEqual(['No']);
  });

  it('text search narrows by taxpayer, entity, parcel or address', async () => {
    const h = mount();
    await settle(h);
    h.c.OnSearchChange('magna');
    expect(h.c.VisibleRows.length).toBe(1);
    expect(h.c.VisibleRows[0].entityName).toBe('Magna Properties Inc.');
  });

  it('opening a subject puts it in the URL, shows the slide-in and reads the lead parcel\'s reasoning', async () => {
    const h = mount();
    await settle(h);
    const row = h.c.VisibleRows[2];
    await h.c.OpenSubject(row);
    expect(h.pushed.at(-1)).toEqual({ subject: row.id });
    expect(h.c.Selected?.id).toBe(row.id);
    expect(h.c.SlideInVisible).toBe(true);
    expect(h.state.calls.some((p) => (p.ExtraFilter ?? '').toUpperCase().includes(String(row.leadParcelId).toUpperCase()))).toBe(true);
  });

  it('a deep link (?subject=) opens that subject after the load, and a later URL change closes it', async () => {
    const id = String(fx.rows[1]['ID']);
    const h = mount({ subject: id });
    await settle(h);
    await vi.waitFor(() => expect(h.c.Selected?.id).toBe(id));
    (h.c as unknown as { OnQueryParamsChanged(p: Record<string, string>, s: string): void }).OnQueryParamsChanged({}, 'popstate');
    expect(h.c.Selected).toBeNull();
  });

  it('the slide-in lists every member with its owner and parent owner (final review I4)', async () => {
    const h = mount();
    await settle(h);
    await h.c.OpenSubject(h.c.VisibleRows.find((r) => r.memberCount > 1)!);
    h.fixture.detectChanges();
    const cells = Array.from((h.fixture.nativeElement as HTMLElement).querySelectorAll('[data-testid="arl-members"] tbody tr')).map((tr) => tr.textContent ?? '');
    expect(cells.length).toBe(3);
    expect(cells[1]).toContain('BRIGGS FLATS LLC');
    expect(cells[0]).toContain('Magna Properties Inc.');
  });

  it('warns when the note was written for other parcels (final review I3)', async () => {
    const h = mount();
    await settle(h);
    const row = { ...h.c.VisibleRows.find((r) => r.memberCount > 1)!, noteId: 'N1', note: 'old', noteMembersChanged: true, noteMemberParcels: '491112223011000101' };
    await h.c.OpenSubject(row);
    h.fixture.detectChanges();
    const warn = (h.fixture.nativeElement as HTMLElement).querySelector('[data-testid="arl-note-moved"]') as (HTMLElement & { Message?: string }) | null;
    expect(warn?.Message).toContain('491112223011000101');
  });

  it('reads the slide-in reasoning for this recommendation, not any current one of the parcel (final review M6)', async () => {
    const h = mount();
    await settle(h);
    const row = h.c.VisibleRows[0];
    await h.c.OpenSubject(row);
    expect(h.state.calls.some((p) => (p.ExtraFilter ?? '').includes(`AppealRecommendationID = '${row.id}'`))).toBe(true);
  });

  it('saves the note against the subject and shows it in the list without a reload', async () => {
    const h = mount();
    await settle(h);
    const row = h.c.VisibleRows.find((r) => r.memberCount > 1)!;
    await h.c.OpenSubject(row);
    h.c.NoteDraft = 'Ask for the rent roll.';
    await h.c.SaveNote();
    expect(h.state.saved).toHaveLength(1);
    expect(h.state.saved[0]).toMatchObject({ SubjectKind: 'Parcel', ParcelID: row.subjectParcelId, AssessmentYear: 2026, Note: 'Ask for the rent roll.' });
    expect(h.c.AllRows.find((r) => r.id === row.id)!.note).toBe('Ask for the rent roll.');
    expect(listCalls(h.state)).toHaveLength(2);
  });

  it('exports exactly the rows on screen, with every parcel number', async () => {
    const h = mount();
    await settle(h);
    h.c.OnDisplayedRowsChanged(h.c.VisibleRows.slice(0, 2));
    h.c.OpenExportDialog();
    const data = h.c.ExportDialogConfig!.data as Raw[];
    expect(data.length).toBe(2);
    expect(data[0]['Parcels']).toBe(h.c.VisibleRows[0].allParcelNumbers);
  });

  it('a failed read shows the error, never an empty list', async () => {
    const h = mount();
    const p = h.c.Provider as unknown as { RunView: () => Promise<unknown> };
    p.RunView = async () => ({ Success: false, ErrorMessage: 'simulated failure', Results: [] });
    await settle(h);
    expect(h.c.LoadError).toMatch(/simulated failure/);
    // mj-alert is stubbed here, so read the message bound to it rather than rendered text
    const alert = (h.fixture.nativeElement as HTMLElement).querySelector('[data-testid="arl-error"]') as (HTMLElement & { Message?: string }) | null;
    expect(alert?.Message).toMatch(/simulated failure/);
    expect(h.c.VisibleRows).toEqual([]);
  });
});

describe('Appeal review, part 1: the Rep Rec queue (plan 2026-10-03, revisions 1 and 2)', () => {
  const key = (k: string) => new KeyboardEvent('keydown', { key: k });
  const decisions = (h: Harness) => h.state.saved.filter((x) => 'Decision' in x && x['Decision']);

  it('Y in review mode records Yes and moves to the next row on screen; at the last row it stops and says the list is done', async () => {
    const h = mount(); await settle(h);
    const [first, second] = h.c.VisibleRows;
    await h.c.OpenSubject(first); h.c.ReviewMode = true;
    await h.c.OnKey(key('y'), null);
    expect(decisions(h).at(-1)).toMatchObject({ Decision: 'Yes', RuleVerdictAtDecision: 'Appeal' });
    expect(h.c.Selected!.id).toBe(second.id);
    const last = h.c.VisibleRows.at(-1)!;
    await h.c.OpenSubject(last);
    await h.c.OnKey(key('y'), null);
    expect(h.c.Selected!.id).toBe(last.id);
    expect(h.c.QueueDone).toBe(true);
  });

  it('keys typed in the note box type text and never decide, move, undo or open anything', async () => {
    const h = mount(); await settle(h);
    await h.c.OpenSubject(h.c.VisibleRows[0]); h.c.ReviewMode = true; h.fixture.detectChanges();
    const ta = (h.fixture.nativeElement as HTMLElement).querySelector('#arl-note-text') as HTMLTextAreaElement;
    for (const k of ['y', 'n', 'm', 'j', 'k', 'u', 'c', 'a', 'Escape']) await h.c.OnKey(key(k), ta);
    expect(decisions(h)).toHaveLength(0);
    expect(h.c.Selected!.id).toBe(h.c.VisibleRows[0].id);
    expect(h.c.SlideInVisible).toBe(true);
  });

  it('a Rep Rec that differs from the Auto Rec asks for a reason before saving', async () => {
    const h = mount(); await settle(h);
    await h.c.OpenSubject(h.c.VisibleRows.find((r) => r.recommendation === 'Yes')!); h.c.ReviewMode = true;
    await h.c.OnKey(key('n'), null);
    expect(h.c.ReasonPending).toBe('No');
    expect(decisions(h)).toHaveLength(0);
    await h.c.Decide('No', 'recent-sale');
    expect(decisions(h).at(-1)).toMatchObject({ Decision: 'No', ReasonCode: 'recent-sale' });
    expect(h.c.ReasonPending).toBeNull();
  });

  it('the queue follows the rows on screen, in screen order (revision 1, B2)', async () => {
    const h = mount(); await settle(h);
    const onScreen = [...h.c.VisibleRows].reverse();
    h.c.OnDisplayedRowsChanged(onScreen);
    await h.c.OpenSubject(onScreen[0]); h.c.ReviewMode = true;
    await h.c.OnKey(key('j'), null);
    expect(h.c.Selected!.id).toBe(onScreen[1].id);
  });

  it('under the Undecided filter, Y three times decides three different subjects in screen order (revision 1, B3)', async () => {
    const h = mount(); await settle(h);
    expect(h.c.Prefs.undecided).toBe(true);
    const order = h.c.VisibleRows.map((r) => r.id);
    await h.c.OpenSubject(h.c.VisibleRows[0]); h.c.ReviewMode = true;
    const seen: string[] = [];
    for (let i = 0; i < 3; i++) { seen.push(h.c.Selected!.id); await h.c.OnKey(key('y'), null); }
    expect(seen).toEqual(order.slice(0, 3));
    expect(new Set(decisions(h).map((d) => String(d['ParcelID'] ?? d['PropertyID']))).size).toBe(3);
  });

  it('progress ignores the decision filters, so it does not shrink as the rep works (revision 1, B4)', async () => {
    const h = mount(); await settle(h);
    await h.c.OpenSubject(h.c.VisibleRows[0]); h.c.ReviewMode = true;
    await h.c.OnKey(key('y'), null); h.fixture.detectChanges();
    expect(h.c.Progress).toEqual({ decided: 1, total: 4 });
    expect((h.fixture.nativeElement as HTMLElement).textContent).toContain('1 of 4 decided');
  });

  it('U undoes the last call and goes back to that subject (revision 1, G3)', async () => {
    const h = mount(); await settle(h);
    const first = h.c.VisibleRows[0];
    await h.c.OpenSubject(first); h.c.ReviewMode = true;
    await h.c.OnKey(key('y'), null);
    await h.c.OnKey(key('u'), null);
    expect(h.state.deleted).toHaveLength(1);
    expect(h.c.AllRows.find((r) => r.id === first.id)!.decision).toBeNull();
    expect(h.c.Selected!.id).toBe(first.id);
  });

  it('bulk names the count, skips decided rows unless overwrite, and touches only the rows in view', async () => {
    const h = mount(); await settle(h);
    h.c.ToggleFlag('undecided');                            // show decided rows too, so the skip is visible
    await h.c.OpenSubject(h.c.VisibleRows[0]); await h.c.Decide('Yes', null);
    h.state.saved.length = 0;
    h.c.OpenBulk();
    expect(h.c.BulkCount).toBe(4);                          // Yes and Maybe rows in view; the No and Exempt rows are not
    await h.c.ConfirmBulk('Maybe', false);
    expect(decisions(h)).toHaveLength(3);                   // the decided row is skipped
    expect(decisions(h).every((x) => x['Decision'] === 'Maybe')).toBe(true);
    expect(h.c.AllRows.find((r) => r.recommendation === 'No')!.decision).toBeNull();
    h.state.saved.length = 0;
    await h.c.ConfirmBulk('No', true);
    expect(decisions(h)).toHaveLength(4);                   // overwrite reaches every row in view
  });

  it('the drawer header shows name, type, class and sub-class; the strip shows what the call turns on; documents load grouped', async () => {
    const h = mount(); await settle(h);
    const r = h.c.VisibleRows[0];
    await h.c.OpenSubject(r);
    await vi.waitFor(() => expect(h.c.IsDocumentsLoading).toBe(false));
    h.fixture.detectChanges();
    const el = h.fixture.nativeElement as HTMLElement;
    const head = el.querySelector('[data-testid="arl-drawer-head"]')!.textContent ?? '';
    expect(head).toContain(r.displayType!); expect(head).toContain(r.classLabel!); expect(head).toContain(r.subClass!);
    expect(head).toContain(r.displayName!);
    const strip = el.querySelector('[data-testid="arl-strip"]')!.textContent ?? '';
    expect(strip).toContain('Auto Rec'); expect(strip).toContain(h.c.Money(r.ask));
    const docs = el.querySelector('[data-testid="arl-documents"]')!.textContent ?? '';
    expect(docs).toContain('Record card'); expect(docs).toContain('PRC 2026'); expect(docs).toContain('no link on file');
    expect(r.cardUrl).toMatch(/^https?:\/\//);
  });

  it('prefetches the next subject while the rep reads this one; opening it mid-prefetch waits instead of reading again (revision 1, O2)', async () => {
    const h = mount(); await settle(h);
    const [first, second] = h.c.VisibleRows;
    await h.c.OpenSubject(first);
    const forSecond = () => h.state.calls.filter((p) => (p.ExtraFilter ?? '').toUpperCase().includes(`PARCELID = '${String(second.leadParcelId).toUpperCase()}'`)).length;
    await vi.waitFor(() => expect(forSecond()).toBe(1));
    await h.c.OpenSubject(second);
    expect(forSecond()).toBe(1);
  });

  it('Escape closes the drawer; J and K move without deciding', async () => {
    const h = mount(); await settle(h);
    const [first, second] = h.c.VisibleRows;
    await h.c.OpenSubject(first); h.c.ReviewMode = true;
    await h.c.OnKey(key('j'), null); expect(h.c.Selected!.id).toBe(second.id);
    await h.c.OnKey(key('k'), null); expect(h.c.Selected!.id).toBe(first.id);
    expect(decisions(h)).toHaveLength(0);
    await h.c.OnKey(key('Escape'), null);
    expect(h.c.SlideInVisible).toBe(false);
  });

  it('keys do nothing once the screen is off screen (Explorer keeps it alive in another tab) (final review C1)', async () => {
    const h = mount(); await settle(h);
    await h.c.OpenSubject(h.c.VisibleRows[0]); h.c.ReviewMode = true;
    (h.fixture.nativeElement as HTMLElement).remove();
    await h.c.OnKey(key('y'), null);
    await h.c.OnKey(key('Escape'), null);
    expect(decisions(h)).toHaveLength(0);
    expect(h.c.SlideInVisible).toBe(true);
  });

  it('modified and repeated keys are left alone: Cmd+C copies, a held Y decides once (final review I1)', async () => {
    const h = mount(); await settle(h);
    await h.c.OpenSubject(h.c.VisibleRows[0]); h.c.ReviewMode = true;
    const open = vi.spyOn(window, 'open').mockImplementation(() => null);
    const cmdC = new KeyboardEvent('keydown', { key: 'c', metaKey: true, cancelable: true });
    await h.c.OnKey(cmdC, null);
    expect(open).not.toHaveBeenCalled();
    expect(cmdC.defaultPrevented).toBe(false);
    await h.c.OnKey(new KeyboardEvent('keydown', { key: 'y', repeat: true }), null);
    await h.c.OnKey(new KeyboardEvent('keydown', { key: 'y', ctrlKey: true }), null);
    expect(decisions(h)).toHaveLength(0);
  });

  it('a slow prefetch never puts one subject\'s documents under another\'s header (final review I3)', async () => {
    const h = mount(); await settle(h);
    const [first, second, third] = h.c.VisibleRows;
    const fake = h.c.Provider as unknown as { RunViews: (ps: RunViewParams[]) => Promise<unknown[]> };
    const original = fake.RunViews.bind(fake);
    let release!: () => void;
    const gate = new Promise<void>((r) => { release = r; });
    fake.RunViews = async (ps) => {
      if (ps.some((p) => (p.ExtraFilter ?? '').toUpperCase().includes(String(second.leadParcelId).toUpperCase()))) await gate;
      return original(ps);
    };
    await h.c.OpenSubject(first);                 // starts the prefetch of the second subject, which now hangs
    const openingSecond = h.c.OpenSubject(second); // waits on that prefetch
    await h.c.OpenSubject(third);                 // the rep moves on before it lands
    release();
    await openingSecond;
    expect(h.c.Selected!.id).toBe(third.id);
    const numbers = h.c.Documents.flatMap((g) => g.items.map((i) => i.parcelNumber));
    expect(numbers.length).toBeGreaterThan(0);
    expect(numbers.every((n) => n === third.parcelNumber)).toBe(true);
  });

  it('the drawer says when the name and type come from CoStar (final review I5)', async () => {
    const h = mount(); await settle(h);
    const r = h.c.VisibleRows.find((x) => x.nameSource === 'CoStar')!;
    await h.c.OpenSubject(r); h.fixture.detectChanges();
    const head = (h.fixture.nativeElement as HTMLElement).querySelector('[data-testid="arl-drawer-head"]')!;
    expect(head.querySelector('[data-testid="arl-name-source"]')?.textContent?.trim()).toBe('CoStar');
  });

  it('a subject open but not on screen does not end the queue: Y moves to the first row on screen (final review M5)', async () => {
    const h = mount(); await settle(h);
    const offScreen = h.c.AllRows.find((r) => r.recommendation === 'No')!;   // Auto Rec No: not in the default view
    await h.c.OpenSubject(offScreen); h.c.ReviewMode = true;
    await h.c.OnKey(key('n'), null);                                          // agrees with the Auto Rec: saves at once
    expect(h.c.QueueDone).toBe(false);
    expect(h.c.Selected!.id).toBe(h.c.ScreenRows[0].id);
  });

  it('each property shows its 2025 appeal status, rolled up over its parcels (part 2)', async () => {
    const h = mount(); await settle(h);
    const group = h.c.AllRows.find((r) => r.memberCount === 3)!;
    expect(group.priorAppeal).toMatchObject({ code: 'open', text: 'Open (3 of 3 parcels)' });
    const exempt = h.c.AllRows.find((r) => r.exempt)!;
    expect(exempt.priorAppeal).toMatchObject({ code: 'not-appealed', exemptionFiled: true });
    expect(exempt.currentBoard!.code).toBe('not-appealed');
  });

  it('the Not appealed chip keeps only properties nobody appealed (part 2)', async () => {
    const h = mount(); await settle(h);
    h.c.ToggleRecommendation('Exempt');   // the fixture's not-appealed subject is the exempt one, now under its own Auto Rec
    h.c.SetPriorAppealFilter('not-appealed');
    expect(h.c.VisibleRows.length).toBeGreaterThan(0);
    expect(h.c.VisibleRows.every((r) => r.priorAppeal?.code === 'not-appealed')).toBe(true);
    h.c.SetPriorAppealFilter('appealed');
    expect(h.c.VisibleRows.every((r) => r.priorAppeal && r.priorAppeal.code !== 'not-appealed')).toBe(true);
  });

  it('the strip cites the county list a status comes from, without a link (part 2, final review I2)', async () => {
    const h = mount(); await settle(h);
    const group = h.c.AllRows.find((r) => r.memberCount === 3)!;
    h.c.ToggleFlag('undecided');
    await h.c.OpenSubject(group); h.fixture.detectChanges();
    const el = h.fixture.nativeElement as HTMLElement;
    expect(el.querySelector('[data-testid="arl-status-doc"]')!.textContent).toContain('Marion County: parcels appealed for January 1, 2025');
    expect(el.querySelector('[data-testid="arl-members"] a[data-testid="arl-member-status-doc"]')).toBeNull();   // the county list has no link
  });

  it('a board-decided parcel links to its Form 115 batch from the strip and the member table (part 2, final review I2)', async () => {
    // A real board row (6001627, reduced under a December 2025 approval batch) standing in for one of a group's parcels.
    const group = (JSON.parse(readFileSync(`${process.cwd()}/src/__tests__/fixtures/appeal-recommendation-list-rows.json`, 'utf8')) as { rows: Raw[] }).rows;
    const h2 = mount();
    const fake = h2.c.Provider as unknown as { RunView: (p: RunViewParams) => Promise<unknown> };
    const original = fake.RunView.bind(fake);
    const board = statusFx.rows.find((r) => r['GISParcelNumber'] === '6001627')!;
    const lead = group.find((r) => String(r['AllGISParcelNumbers'] ?? '').split(/[;,]\s*/).length === 3)!;
    const gis = String(lead['AllGISParcelNumbers']).split(/[;,]\s*/)[0];
    fake.RunView = async (p) => (p.EntityName === 'Parcel Appeal Statuses'
      ? { Success: true, Results: [...statusFx.rows.filter((r) => r['GISParcelNumber'] !== gis), { ...board, GISParcelNumber: gis }] } : original(p));
    await settle(h2);
    const g2 = h2.c.AllRows.find((r) => r.memberCount === 3)!;
    h2.c.ToggleFlag('undecided');
    await h2.c.OpenSubject(g2); h2.fixture.detectChanges();
    const el2 = h2.fixture.nativeElement as HTMLElement;
    const doc = el2.querySelector('[data-testid="arl-status-doc"] a') as HTMLAnchorElement;
    expect(doc.textContent).toContain('Preliminary Agreement Approvals - December 2025');
    expect(doc.getAttribute('href')).toBe(board['BoardSourceURL']);
    const memberLink = el2.querySelector('[data-testid="arl-members"] a[data-testid="arl-member-status-doc"]') as HTMLAnchorElement;
    expect(memberLink.getAttribute('href')).toBe(board['BoardSourceURL']);
    expect(memberLink.getAttribute('title')).toBe(board['BoardSourceTitle']);
  });

  it('a status read that fails shows an error and leaves the column unknown, never "Not appealed" (part 2)', async () => {
    const h = mount();
    const fake = h.c.Provider as unknown as { RunView: (p: RunViewParams) => Promise<unknown> };
    const original = fake.RunView.bind(fake);
    fake.RunView = async (p) => (p.EntityName === 'Parcel Appeal Statuses' ? { Success: false, ErrorMessage: 'status read failed', Results: [] } : original(p));
    await settle(h);
    expect(h.c.StatusError).toMatch(/status read failed/);
    expect(h.c.AllRows.every((r) => r.priorAppeal === null)).toBe(true);
    expect(h.c.LoadError).toBeNull();
  });

  it('the drawer shows each parcel\'s 2025 appeal status and the strip the property\'s (part 2)', async () => {
    const h = mount(); await settle(h);
    const group = h.c.AllRows.find((r) => r.memberCount === 3)!;
    h.c.ToggleFlag('undecided');
    await h.c.OpenSubject(group); h.fixture.detectChanges();
    const el = h.fixture.nativeElement as HTMLElement;
    const members = Array.from(el.querySelectorAll('[data-testid="arl-members"] tbody tr')).map((tr) => tr.textContent ?? '');
    expect(members.every((t) => t.includes('Open'))).toBe(true);
    expect(el.querySelector('[data-testid="arl-strip"]')!.textContent).toContain('Open (3 of 3 parcels)');
  });
});

describe('Appeal Rec Notes in the drawer (part 3)', () => {
  const detail = (over: Partial<RecNoteDetail> = {}): RecNoteDetail => ({ id: 'N1', text: 'Yes — 4 signals support a lower value.', origin: 'drafted', draftText: 'Yes — 4 signals support a lower value.',
    draftOrigin: 'drafted', factsChanged: false, editedBy: null,
    items: [{ id: 'support:S7', kind: 'support', text: 'Boards lowered 184 like properties, 2023–2025', documents: [{ id: 'D1', title: 'PTABOA Final Determinations - June 2026', url: 'https://example.test/115.pdf' }] },
            { id: 'driver:signals', kind: 'driver', text: '4 signals support a lower value (2 needed)', documents: [] }], ...over });
  function api(over: Partial<RecNoteApi> = {}): RecNoteApi {
    return { load: vi.fn(async () => detail()), saveEdit: vi.fn(async (_p, _id, t: string) => detail({ text: t, origin: 'edited', editedBy: 'Abe' })),
      revert: vi.fn(async () => detail()), redraft: vi.fn(async () => ({ noteText: 'Yes — redrafted.', origin: 'drafted' as const, failures: [] })),
      findId: vi.fn(async () => 'N1'), ...over };
  }
  async function open(h: Harness, a: RecNoteApi): Promise<RecommendationListRow> {
    (h.c as unknown as { recNoteApi: RecNoteApi }).recNoteApi = a;
    await settle(h);
    const row = { ...h.c.AllRows[0], recNote: { id: 'N1', text: 'Yes — 4 signals support a lower value.', origin: 'drafted' as const, factsChanged: false } };
    await h.c.OpenSubject(row); h.fixture.detectChanges();
    return row;
  }
  const el = (h: Harness) => h.fixture.nativeElement as HTMLElement;

  it('shows the note at the top of the strip and lists what it was built from, each fact linking its documents', async () => {
    const h = mount(); await open(h, api());
    expect(el(h).querySelector('[data-testid="arl-recnote"]')!.textContent).toContain('Yes — 4 signals support a lower value.');
    const facts = el(h).querySelectorAll('[data-testid="arl-recnote-builtfrom"] li');
    expect(facts.length).toBe(2);
    const link = facts[0].querySelector('a') as HTMLAnchorElement;
    expect(link.getAttribute('href')).toBe('https://example.test/115.pdf'); expect(link.textContent).toContain('June 2026');
  });

  it('an edit saves the rep\'s words, marks them edited by the rep, and Revert restores the draft', async () => {
    const a = api(); const h = mount(); await open(h, a);
    h.c.EditRecNote(); h.c.RecNoteDraft = 'Yes — my words.'; await h.c.SaveRecNote(); h.fixture.detectChanges();
    expect(a.saveEdit).toHaveBeenCalledWith(expect.anything(), 'N1', 'Yes — my words.');
    expect(el(h).querySelector('[data-testid="arl-recnote"]')!.textContent).toContain('✎ edited by Abe');
    expect(h.c.AllRows.find((r) => r.id === h.c.Selected!.id)!.recNote.origin).toBe('edited');
    await h.c.RevertRecNote(); h.fixture.detectChanges();
    expect(a.revert).toHaveBeenCalledWith(expect.anything(), 'N1');
    expect(el(h).querySelector('[data-testid="arl-recnote"]')!.textContent).not.toContain('edited by');
  });

  it('Redraft sends the instruction and shows the new note; a template result says the draft did not pass the checker', async () => {
    const a = api({ redraft: vi.fn(async () => ({ noteText: 'Yes — boards lowered 184 like properties.', origin: 'template' as const, failures: ['not on the fact sheet: $1'] })),
      load: vi.fn(async () => detail({ text: 'Yes — boards lowered 184 like properties.', origin: 'template' })) });
    const h = mount(); const row = await open(h, a);
    h.c.RedraftInstruction = 'mention the boards'; await h.c.RedraftRecNote(); h.fixture.detectChanges();
    expect(a.redraft).toHaveBeenCalledWith(expect.anything(), row.id, 'mention the boards');
    expect(el(h).querySelector('[data-testid="arl-recnote"]')!.textContent).toContain('Yes — boards lowered 184 like properties.');
    expect(el(h).querySelector('[data-testid="arl-recnote-status"]')!.textContent).toMatch(/template.*did not pass the checker/);
  });

  it('the Redraft box says no figures belong in the instruction (final review C1)', async () => {
    const h = mount(); await open(h, api());
    expect(el(h).querySelector('[data-testid="arl-redraft-hint"]')!.textContent).toMatch(/No figures/);
  });

  it('a failed redraft shows an error and leaves the note as it was', async () => {
    const a = api({ redraft: vi.fn(async () => { throw new Error('Appeal Rec Note: redraft failed: model unavailable'); }) });
    const h = mount(); await open(h, a);
    await h.c.RedraftRecNote(); h.fixture.detectChanges();
    expect(h.c.RecNoteError).toMatch(/model unavailable/);
    expect(el(h).querySelector('[data-testid="arl-recnote"]')!.textContent).toContain('Yes — 4 signals support a lower value.');
  });

  it('the "Facts changed since edit" chip keeps only edited notes whose facts moved', async () => {
    const h = mount(); await settle(h);
    h.c.AllRows = h.c.AllRows.map((r, i) => (i === 0 ? { ...r, recommendation: 'Yes', recNote: { id: 'N', text: 'Yes — x.', origin: 'edited' as const, factsChanged: true } } : r));
    h.c.ToggleFlag('factsChanged'); h.c.ToggleFlag('undecided');
    expect(h.c.VisibleRows.length).toBe(1);
    expect(h.c.VisibleRows[0].recNote.factsChanged).toBe(true);
  });
});

describe('the Card link opens our held copy (the county address no longer opens from a link)', () => {
  // Invented answers: no real card.
  function seam(h: Harness, read: HeldCardDeps['read']): { deps: HeldCardDeps; navigated: string[]; copied: string[] } {
    const navigated: string[] = []; const copied: string[] = [];
    const deps: HeldCardDeps = { read, openTab: () => ({ navigate: (u) => void navigated.push(u), close: (): void => undefined }),
      pdfUrl: () => 'blob:held', copy: async (t) => void copied.push(t) };
    (h.c as unknown as { cardDeps: () => HeldCardDeps }).cardDeps = () => deps;
    return { deps, navigated, copied };
  }
  async function openGroup(h: Harness): Promise<HTMLElement> {
    await settle(h);
    await h.c.OpenSubject(h.c.VisibleRows.find((r) => r.memberCount > 1)!);
    h.fixture.detectChanges();
    return h.fixture.nativeElement as HTMLElement;
  }

  it('each member\'s Card control opens the held copy and the drawer says when it was retrieved', async () => {
    const h = mount();
    const asked: string[] = [];
    const s = seam(h, async (gis) => { asked.push(gis); return { held: true, pdfBase64: 'JVBERi0=', retrievedAt: '2026-08-25T14:03:11.000Z' }; });
    const el = await openGroup(h);
    const buttons = Array.from(el.querySelectorAll<HTMLButtonElement>('[data-testid="arl-members"] [data-testid="arl-member-card"]'));
    expect(buttons.length).toBe(3);
    expect(el.querySelector('[data-testid="arl-members"] a[href*="maps.indy.gov/AssessorPropertyCards.Reports.Service"]')).toBeNull();
    buttons[0].click();
    await vi.waitFor(() => expect(h.c.CardStatus).not.toBeNull());
    h.fixture.detectChanges();
    expect(asked).toEqual([h.c.Selected!.members[0].gis]);
    expect(s.navigated).toEqual(['blob:held']);
    const status = el.querySelector('[data-testid="arl-card-status"]')!;
    expect(status.textContent).toContain('retrieved from the county on 2026-08-25');
    expect(status.querySelector('a')!.getAttribute('href')).toBe('https://maps.indy.gov/AssessorPropertyCards/');
  });

  it('with no held copy the county search page opens and the parcel number is copied', async () => {
    const h = mount();
    const s = seam(h, async () => ({ held: false, reason: 'No copy of this card is on file.' }));
    await openGroup(h);
    await h.c.OpenCard(h.c.Selected!.members[0].gis);
    h.fixture.detectChanges();
    expect(s.navigated).toEqual(['https://maps.indy.gov/AssessorPropertyCards/']);
    expect(s.copied).toEqual([h.c.Selected!.members[0].gis]);
    expect(h.c.CardStatus).toContain('No copy of this card is on file.');
  });

  it('the status clears when another property is opened', async () => {
    const h = mount();
    seam(h, async () => ({ held: true, pdfBase64: 'JVBERi0=', retrievedAt: '2026-08-25T14:03:11.000Z' }));
    await openGroup(h);
    await h.c.OpenCard(h.c.Selected!.cardGis);
    expect(h.c.CardStatus).not.toBeNull();
    await h.c.OpenSubject(h.c.VisibleRows.find((r) => r.id !== h.c.Selected!.id)!);
    expect(h.c.CardStatus).toBeNull();
  });

  it('a Card click in the grid opens the card for that row', async () => {
    const h = mount();
    const asked: string[] = [];
    seam(h, async (gis) => { asked.push(gis); return { held: true, pdfBase64: 'JVBERi0=', retrievedAt: '2026-08-25T14:03:11.000Z' }; });
    await settle(h);
    const r = h.c.VisibleRows[0];
    await h.c.OnCardClicked(r);
    expect(asked).toEqual([r.cardGis]);
  });
});

