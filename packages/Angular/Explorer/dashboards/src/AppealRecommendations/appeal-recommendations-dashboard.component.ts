import { ChangeDetectionStrategy, ChangeDetectorRef, Component, ElementRef, HostListener, inject } from '@angular/core';
import { BaseDashboard, BaseResourceComponent } from '@memberjunction/ng-shared';
import { RegisterClass } from '@memberjunction/global';
import { ResourceData, UserInfoEngine } from '@memberjunction/core-entities';
import { RunView } from '@memberjunction/core';
import { MJNotificationService } from '@memberjunction/ng-notifications';
import { MJConfirmService } from '@memberjunction/ng-ui-components';
import { ExportDialogConfig, ExportDialogResult } from '@memberjunction/ng-export-service';
import { ExportColumn } from '@memberjunction/export-engine';
import { AppealReasoning, fetchParcelReasoning } from '../PropertySearch/appeal-reasoning';
import { INDIANA_APP_ID } from '../AppealWorkbench/appeal-workbench.component';
import { AgentToolResult } from '../shared/agent-tool-validation';
import {
  RecommendationListRow, ListFilters, ListTotals, RECOMMENDATION_ORDER, RECOMMENDATION_LABEL, DECISION_REASONS, RepRec, RepRecReason,
  applyFilters, workOrderSort, totals, fetchRecommendationList, saveNote, exportRow, saveDecision, bulkDecision, deleteDecision, nextRow, progress,
} from './appeal-recommendation-list';
import { DocumentGroup, fetchSubjectDocuments } from './appeal-recommendation-documents';
import { RecNoteDetail, findRecNoteId, loadRecNote, redraftRecNote, revertRecNote, saveRecNoteEdit } from './appeal-rec-note';
import { SubjectCache, isTypingTarget, keyAction } from './appeal-review-keys';
import { COUNTY_CARD_SEARCH_URL, HeldCardDeps, browserCardDeps, openCard } from './held-card';
import { ParcelStatus, StatusDocument, fetchAppealStatuses, rollUpStatus } from './appeal-status';
import { APPEAL_REC_COLUMNS, AppealRecPrefs, DEFAULT_PREFS, PREFS_KEY, buildAgentContext, columnsForYear, parsePrefs, serializePrefs } from './appeal-recommendations-view';

/** The client-tool shape NavigationService.SetAgentClientTools accepts (declared locally, as the other dashboards do). */
interface AgentClientTool {
  Name: string;
  Description: string;
  ParameterSchema: Record<string, unknown>;
  Handler: (params: Record<string, unknown>) => Promise<AgentToolResult>;
}

/** The Appeal Rec Note operations the drawer uses (part 3); one object so a test can stand in for the server. */
export interface RecNoteApi {
  load: typeof loadRecNote; saveEdit: typeof saveRecNoteEdit; revert: typeof revertRecNote; redraft: typeof redraftRecNote; findId: typeof findRecNoteId;
}

/**
 * The Appeal Recommendation screen: every current appeal recommendation as one row per subject (multi-parcel sites
 * rolled up in the view), in the tier-first work order, with filters, column choice, export, and a slide-in with the
 * reasoning and the practitioner's note.
 *
 * Spec: Indiana_Tax_Expert/docs/superpowers/specs/2026-10-02-appeal-recommendation-screen-design.md. Practitioner only.
 * MemberJunction guides followed: guides/DASHBOARD_BEST_PRACTICES.md (page chrome, Load Once Filter Client-Side,
 * UserInfoEngine preferences), packages/Angular/CLAUDE.md (query params round-trip through OnQueryParamsChanged),
 * packages/AI/Agents/AGENT_CONTEXT_GUIDE.md (context plus a view-only tool).
 */
@Component({
  standalone: false,
  selector: 'mj-appeal-recommendations-dashboard',
  templateUrl: './appeal-recommendations-dashboard.component.html',
  styleUrls: ['./appeal-recommendations-dashboard.component.css'],
  changeDetection: ChangeDetectionStrategy.OnPush,
})
@RegisterClass(BaseDashboard, 'AppealRecommendationsResource')
@RegisterClass(BaseResourceComponent, 'AppealRecommendationsResource')
export class AppealRecommendationsDashboardComponent extends BaseDashboard {
  private cdr = inject(ChangeDetectorRef);
  private notifications = inject(MJNotificationService);
  private confirm = inject(MJConfirmService);
  private host = inject(ElementRef<HTMLElement>);

  public IsLoading = false;
  public LoadError: string | null = null;
  /** The appeal-status read failed: the list still shows, the status columns read "—" (never "Not appealed"). */
  public StatusError: string | null = null;
  public Year: number | null = null;
  public AllRows: RecommendationListRow[] = [];
  /** AllRows after the toolbar filters, in work order: what the grid receives. */
  public VisibleRows: RecommendationListRow[] = [];
  /** What the grid shows after its own column filters and sort; the export reads this. Null until the grid reports. */
  public DisplayedRows: RecommendationListRow[] | null = null;
  public Totals: ListTotals = { count: 0, currentAV: 0, savingsAtAsk: 0, expectedSavings: 0 };

  public SearchTerm = '';
  public Prefs: AppealRecPrefs = parsePrefs(null);
  public readonly RecommendationOptions = RECOMMENDATION_ORDER;
  public TypeGroupOptions: Array<{ Value: string | null; Label: string }> = [];
  public NeighborhoodOptions: Array<{ Value: string | null; Label: string }> = [];
  public ColumnsOpen = false;
  /** The column chooser's entries, with the value headers named for the year on screen. */
  public get Columns(): Array<{ key: string; label: string }> {
    return columnsForYear(this.Year).map((c) => ({ key: c.key, label: c.label }));
  }

  public Selected: RecommendationListRow | null = null;
  public SlideInVisible = false;
  public Reasoning: AppealReasoning | null = null;
  public IsReasoningLoading = false;
  public ReasoningError: string | null = null;
  public NoteDraft = '';
  public IsSavingNote = false;
  public NoteError: string | null = null;

  // ───── Review queue state (plan 2026-10-03, revisions 1 and 2) ─────
  public ReviewMode = false;
  public QueueDone = false;
  /** A Rep Rec that differs from the Auto Rec, waiting for its reason. */
  public ReasonPending: RepRec | null = null;
  public ShowKeyHelp = false;
  public DecisionError: string | null = null;
  public readonly Reasons = DECISION_REASONS;
  public readonly RepRecOptions: RepRec[] = ['Yes', 'Maybe', 'No'];
  public BulkOpen = false;
  public BulkCount = 0;
  public BulkChoice: RepRec = 'No';
  public BulkOverwrite = false;
  public BulkRunning = false;
  public BulkDone = 0;
  public BulkTotal = 0;
  public BulkMessage: string | null = null;
  private bulkCancel = false;
  public Documents: DocumentGroup[] = [];
  /** The Appeal Rec Note of the open subject, with the facts it was built from (part 3). */
  public RecNote: RecNoteDetail | null = null;
  public RecNoteError: string | null = null;
  /** A one-line result of the last redraft ("template: the draft did not pass the checker"). */
  public RecNoteStatus: string | null = null;
  public IsRecNoteBusy = false;
  public RecNoteEditing = false;
  public RecNoteDraft = '';
  public RedraftInstruction = '';
  public RecNoteBuiltFromOpen = false;
  protected recNoteApi: RecNoteApi = { load: loadRecNote, saveEdit: saveRecNoteEdit, revert: revertRecNote, redraft: redraftRecNote, findId: findRecNoteId };
  /** What the last Card click opened: our held copy with its retrieval date, or the county's search page and why. */
  public CardStatus: string | null = null;
  public readonly CountyCardSearchUrl = COUNTY_CARD_SEARCH_URL;
  public IsDocumentsLoading = false;
  public DocumentsError: string | null = null;
  private undoStack: Array<{ rowId: string; prev: RepRec | null; prevReason: string | null; newDecisionId: string }> = [];
  private cache = new SubjectCache<{ reasoning: AppealReasoning | null; documents: DocumentGroup[] }>(10);
  /** Prefetches in flight, by subject: a second call waits on the first, and opening the subject waits instead of reading again. */
  private prefetching = new Map<string, Promise<void>>();

  public ShowExportDialog = false;
  public ExportDialogConfig: ExportDialogConfig | null = null;

  /** A ?subject= that arrived before the rows did. */
  private pendingSubject: string | null = null;

  async GetResourceDisplayName(_data: ResourceData): Promise<string> {
    return 'Appeal Recommendation';
  }

  protected initDashboard(): void {
    this.Prefs = this.readPrefs();
    this.pendingSubject = this.GetQueryParams()['subject'] || null;
    this.navigationService.SetAgentClientTools(this, this.buildAgentTools());
  }

  protected async loadData(): Promise<void> {
    this.IsLoading = true;
    this.LoadError = null;
    this.cdr.markForCheck();
    try {
      const { year, rows } = await fetchRecommendationList(RunView.FromMetadataProvider(this.ProviderToUse));
      this.Year = year;
      this.AllRows = await this.withStatuses(rows, year);
      this.buildOptions();
      this.recompute();
      if (this.pendingSubject) await this.selectById(this.pendingSubject);
    } catch (e) {
      this.LoadError = e instanceof Error ? e.message : String(e);
      this.AllRows = [];
      this.recompute();
    } finally {
      this.IsLoading = false;
      this.cdr.markForCheck();
    }
  }

  /** Attaches each property's prior-year appeal and current-year board status (part 2). A failed read leaves them null and says so. */
  private async withStatuses(rows: RecommendationListRow[], year: number | null): Promise<RecommendationListRow[]> {
    this.StatusError = null;
    if (year == null || !rows.length) return rows;
    let statuses: Map<string, ParcelStatus>;
    try { statuses = await fetchAppealStatuses(RunView.FromMetadataProvider(this.ProviderToUse), year); }
    catch (e) { this.StatusError = e instanceof Error ? e.message : String(e); return rows; }
    return rows.map((r) => {
      const gis = r.members.map((m) => m.gis).filter((g): g is string => !!g);
      return { ...r, priorAppeal: rollUpStatus(gis, year - 1, statuses), currentBoard: rollUpStatus(gis, year, statuses) };
    });
  }

  public SetPriorAppealFilter(v: 'any' | 'appealed' | 'not-appealed'): void {
    this.updatePrefs({ priorAppeal: this.Prefs.priorAppeal === v ? 'any' : v });
  }

  /** The document a member parcel's prior-year status comes from (the board batch has a link; the county list does not). */
  public MemberStatusDocument(gis: string | null): StatusDocument | null {
    if (!gis || !this.Selected?.priorAppeal) return null;
    return this.Selected.priorAppeal.members.find((m) => m.gis === gis)?.document ?? null;
  }

  public MemberStatus(gis: string | null): string {
    if (!gis || !this.Selected?.priorAppeal) return '—';
    return this.Selected.priorAppeal.members.find((m) => m.gis === gis)?.text ?? 'Not appealed';
  }

  // ───── Filters ─────

  public get Filters(): ListFilters {
    return {
      text: this.SearchTerm, recommendations: new Set(this.Prefs.recommendations),
      typeGroups: this.Prefs.typeGroup ? [this.Prefs.typeGroup] : [], neighborhoods: this.Prefs.neighborhood ? [this.Prefs.neighborhood] : [],
      hasNote: this.Prefs.hasNote,
      undecided: this.Prefs.undecided, differs: this.Prefs.differs, ruleChanged: this.Prefs.ruleChanged, typeDisagrees: this.Prefs.typeDisagrees,
      factsChanged: this.Prefs.factsChanged, priorAppeal: this.Prefs.priorAppeal,
    };
  }

  public ToggleFlag(flag: 'undecided' | 'differs' | 'ruleChanged' | 'typeDisagrees' | 'factsChanged'): void {
    this.updatePrefs({ [flag]: !this.Prefs[flag] });
  }

  /** "My queue": Auto Rec Yes and Maybe, undecided, in work order. "Clear the No list": Auto Rec No, undecided, largest AV first. */
  public ApplyPreset(preset: 'queue' | 'no-list'): void {
    this.updatePrefs(preset === 'queue'
      ? { recommendations: ['Yes', 'Maybe'], undecided: true, differs: false, ruleChanged: false, typeDisagrees: false, sortMode: 'work' }
      : { recommendations: ['No'], undecided: true, differs: false, ruleChanged: false, typeDisagrees: false, sortMode: 'av' });
  }

  /** The rows on screen, in screen order: the grid's own sort and column filters when it has reported them. */
  public get ScreenRows(): RecommendationListRow[] { return this.DisplayedRows ?? this.VisibleRows; }

  /** Progress over the rows matching every filter except the Rep Rec ones, so it does not shrink as the rep works (revision 1, B4). */
  public get Progress(): { decided: number; total: number } {
    return progress(applyFilters(this.AllRows, { ...this.Filters, undecided: false, differs: false, ruleChanged: false }));
  }

  /** "High 812 of 2,078 · Medium …" for the progress line's tooltip (revision 1, O4). */
  public get ProgressDetail(): string {
    const rows = applyFilters(this.AllRows, { ...this.Filters, undecided: false, differs: false, ruleChanged: false });
    return ['High', 'Medium', 'Low'].map((t) => { const p = progress(rows.filter((r) => r.tier === t)); return `${t} ${p.decided} of ${p.total}`; }).join(' · ');
  }

  public IsRecommendationOn(r: string): boolean { return this.Prefs.recommendations.includes(r); }
  public CountOf(r: string): number { return this.AllRows.filter((x) => x.recommendation === r).length; }

  public ToggleRecommendation(r: string): void {
    const on = this.Prefs.recommendations.includes(r);
    const next = on ? this.Prefs.recommendations.filter((x) => x !== r) : [...this.Prefs.recommendations, r];
    this.updatePrefs({ recommendations: next.length ? next : [r] });
  }

  public OnSearchChange(term: string): void {
    this.SearchTerm = term ?? '';
    this.recompute();
  }

  public OnTypeGroupChange(v: string | null): void { this.updatePrefs({ typeGroup: v || null }); }
  public OnNeighborhoodChange(v: string | null): void { this.updatePrefs({ neighborhood: v || null }); }
  public ToggleHasNote(): void { this.updatePrefs({ hasNote: !this.Prefs.hasNote }); }

  public ResetFilters(): void {
    this.SearchTerm = '';
    this.updatePrefs({ recommendations: [...DEFAULT_PREFS.recommendations], typeGroup: null, neighborhood: null, hasNote: false,
      undecided: DEFAULT_PREFS.undecided, differs: false, ruleChanged: false, typeDisagrees: false, sortMode: 'work', priorAppeal: 'any' });
  }

  public IsColumnVisible(key: string): boolean { return this.Prefs.visibleColumns.includes(key); }

  public ToggleColumn(key: string): void {
    const on = this.IsColumnVisible(key);
    const next = on ? this.Prefs.visibleColumns.filter((k) => k !== key) : APPEAL_REC_COLUMNS.map((c) => c.key).filter((k) => k === key || this.Prefs.visibleColumns.includes(k));
    if (next.length) this.updatePrefs({ visibleColumns: next });
  }

  public OnDisplayedRowsChanged(rows: RecommendationListRow[]): void {
    this.DisplayedRows = rows;
    this.Totals = totals(rows);
    this.cdr.markForCheck();
  }

  public get HiddenCount(): number { return this.AllRows.length - this.VisibleRows.length; }

  // ───── Selection, the slide-in and the note ─────

  public async OpenSubject(row: RecommendationListRow): Promise<void> {
    // select first (it sets Selected at once), then the URL: a URL change delivered straight back must find the row
    // already selected, or the subject is selected, read and prefetched twice
    const selecting = this.select(row);
    this.UpdateQueryParams({ subject: row.id });
    await selecting;
  }

  public CloseSubject(): void {
    this.UpdateQueryParams({ subject: null });
    this.clearSelection();
  }

  protected override OnQueryParamsChanged(params: Record<string, string>, _source: 'popstate' | 'deeplink'): void {
    const id = params['subject'] || null;
    if (!this.AllRows.length) { this.pendingSubject = id; return; }
    if (!id) { this.clearSelection(); return; }
    if (id !== this.Selected?.id) void this.selectById(id);
  }

  public async SaveNote(): Promise<void> {
    const row = this.Selected;
    if (!row) return;
    this.IsSavingNote = true;
    this.NoteError = null;
    this.cdr.markForCheck();
    try {
      const saved = await saveNote(this.ProviderToUse, row, this.NoteDraft);
      this.applyNote(row.id, saved.noteId, saved.note);
      this.NoteDraft = saved.note ?? '';
      this.notifications.CreateSimpleNotification(saved.note ? 'Note saved' : 'Note removed', 'success', 2500);
    } catch (e) {
      this.NoteError = e instanceof Error ? e.message : String(e);
    } finally {
      this.IsSavingNote = false;
      this.cdr.markForCheck();
    }
  }

  public CancelNote(): void {
    this.NoteDraft = this.Selected?.note ?? '';
    this.NoteError = null;
  }

  /** Shown when the note was written for a different set of parcels than the subject has now (final review I3). */
  public get NoteMovedMessage(): string | null {
    const r = this.Selected;
    if (!r?.noteMembersChanged) return null;
    return `This note was written for parcels ${r.noteMemberParcels ?? 'not recorded'}; the property now has ${r.allParcelNumbers}. Check it still applies, then save to confirm.`;
  }

  public get NoteChanged(): boolean { return (this.NoteDraft ?? '').trim() !== (this.Selected?.note ?? ''); }

  /** Hand the lead parcel to Analyze a Property (Appeal Workbench), which accepts ?parcel=. */
  public async AnalyzeProperty(): Promise<void> {
    const id = this.Selected?.leadParcelId;
    if (id) await this.navigationService.SwitchToApp(INDIANA_APP_ID, 'Analyze a Property', { parcel: id, analysis: null, section: 'cover' });
  }

  public get SlideInTitle(): string {
    const r = this.Selected;
    if (!r) return '';
    return `${r.recommendation} · ${r.propertyName ?? r.address ?? r.parcelNumber ?? ''}${r.memberCount > 1 ? ` (${r.memberCount} parcels)` : ''}`;
  }

  // ───── Keys, the Rep Rec, undo ─────

  @HostListener('document:keydown', ['$event'])
  public OnDocumentKey(e: KeyboardEvent): void { void this.OnKey(e, e.target); }

  /** One key while the drawer is open. Keys aimed at a field the user is typing in type text and never act. */
  public async OnKey(e: KeyboardEvent, target: EventTarget | null): Promise<void> {
    if (!this.SlideInVisible || !this.Selected || isTypingTarget(target)) return;
    // shortcuts with a modifier belong to the browser (Cmd+C copies), and a held key acts once (final review I1)
    if (e.metaKey || e.ctrlKey || e.altKey || e.repeat) return;
    // Explorer keeps this screen alive in a hidden tab: keys act only while it is on screen (final review C1)
    if (!this.isOnScreen()) return;
    const a = keyAction(e.key, this.ReviewMode);
    if (!a) return;
    if (typeof e.preventDefault === 'function') e.preventDefault();
    switch (a.kind) {
      case 'decide': await this.RequestDecision(a.decision); break;
      case 'next': await this.move(1); break;
      case 'previous': await this.move(-1); break;
      case 'undo': await this.Undo(); break;
      case 'card': await this.OpenCard(this.Selected.cardGis); break;
      case 'documents': (this.host.nativeElement as HTMLElement).querySelector<HTMLElement>('[data-testid="arl-documents"]')?.scrollIntoView?.({ behavior: 'smooth' }); break;
      case 'analyze': await this.AnalyzeProperty(); break;
      case 'help': this.ShowKeyHelp = !this.ShowKeyHelp; break;
      case 'close': this.CloseSubject(); break;
    }
    this.cdr.markForCheck();
  }

  private isOnScreen(): boolean {
    const el = this.host.nativeElement as HTMLElement & { checkVisibility?: () => boolean };
    return el.isConnected && (typeof el.checkVisibility !== 'function' || el.checkVisibility());
  }

  /** The row after this one on screen; the first row on screen when this one is not there (final review M5). */
  private nextOnScreen(id: string): RecommendationListRow | null {
    const rows = this.ScreenRows;
    if (rows.some((r) => r.id === id)) return nextRow(rows, id);
    return rows.find((r) => r.id !== id) ?? null;
  }

  /** A Rep Rec from a key or a button: one that differs from the Auto Rec asks for its reason first. */
  public async RequestDecision(d: RepRec): Promise<void> {
    if (!this.Selected) return;
    if (d !== this.Selected.recommendation) { this.ReasonPending = d; this.cdr.markForCheck(); return; }
    await this.Decide(d, null);
  }

  /** Saves the Rep Rec; in review mode moves to the next row on screen (chosen before the save, revision 1 B3), or says the list is done. */
  public async Decide(d: RepRec, reason: RepRecReason | null): Promise<void> {
    const row = this.Selected;
    if (!row) return;
    const next = this.nextOnScreen(row.id);
    this.DecisionError = null;
    try {
      const saved = await saveDecision(this.ProviderToUse, row, d, reason);
      // undo restores the call this save replaced, as stored, never the screen's possibly stale copy (final review I4)
      this.undoStack.push({ rowId: row.id, prev: saved.previous?.decision ?? null, prevReason: saved.previous?.reason ?? null, newDecisionId: saved.decisionId });
      if (this.undoStack.length > 20) this.undoStack.shift();
      this.patchDecision(row.id, saved.decisionId, d, reason);
      this.ReasonPending = null;
      if (this.ReviewMode) {
        if (next) await this.OpenSubject(this.AllRows.find((r) => r.id === next.id) ?? next);
        else this.QueueDone = true;
      }
    } catch (e) {
      this.DecisionError = e instanceof Error ? e.message : String(e);
    }
    this.cdr.markForCheck();
  }

  public CancelReason(): void { this.ReasonPending = null; }

  /** U: reverses the last Rep Rec of this session and goes back to that subject (revision 1, G3). */
  public async Undo(): Promise<void> {
    const last = this.undoStack.pop();
    if (!last) return;
    const row = this.AllRows.find((r) => r.id === last.rowId);
    if (!row) return;
    try {
      if (last.prev == null) {
        await deleteDecision(this.ProviderToUse, last.newDecisionId);
        this.patchDecision(row.id, null, null, null);
      } else {
        const restored = await saveDecision(this.ProviderToUse, row, last.prev, (last.prevReason as RepRecReason | null));
        this.patchDecision(row.id, restored.decisionId, last.prev, last.prevReason);
      }
      this.QueueDone = false;
      await this.OpenSubject(this.AllRows.find((r) => r.id === row.id) ?? row);
    } catch (e) {
      this.DecisionError = e instanceof Error ? e.message : String(e);
    }
    this.cdr.markForCheck();
  }

  public get CanUndo(): boolean { return this.undoStack.length > 0; }

  // ───── Bulk ─────

  public OpenBulk(): void {
    this.BulkOpen = true;
    this.BulkCount = this.ScreenRows.length;
    this.BulkMessage = null;
    this.cdr.markForCheck();
  }

  public CloseBulk(): void { if (!this.BulkRunning) this.BulkOpen = false; }
  public CancelBulkRun(): void { this.bulkCancel = true; }

  /** One Rep Rec for every row in view, after a confirmation naming the count; skips decided rows unless overwrite. */
  public async ConfirmBulk(decision: RepRec, overwrite: boolean): Promise<void> {
    const rows = [...this.ScreenRows];
    const differ = rows.filter((r) => r.recommendation !== decision).length;
    const ok = await this.confirm.Confirm({
      title: 'Bulk Rep Rec', confirmText: `Set ${decision}`,
      message: `Set the Rep Rec to ${decision} on ${rows.length} ${rows.length === 1 ? 'property' : 'properties'}${overwrite ? ', replacing earlier calls' : '; properties already decided are skipped'}?`,
      detail: differ ? `${differ} of them have a different Auto Rec. A bulk call records no reason.` : undefined,
    });
    if (!ok) return;
    this.BulkRunning = true; this.bulkCancel = false; this.BulkDone = 0; this.BulkTotal = rows.length;
    this.cdr.markForCheck();
    const r = await bulkDecision(this.ProviderToUse, rows, decision, overwrite,
      (done, total) => { this.BulkDone = done; this.BulkTotal = total; this.cdr.markForCheck(); }, () => this.bulkCancel);
    for (const s of r.savedRows) this.patchDecision(s.id, s.decisionId, decision, null, false);
    this.recompute();
    this.BulkRunning = false;
    this.BulkMessage = `${r.saved} saved, ${r.skipped} skipped${r.failed.length ? `, ${r.failed.length} failed (first: ${r.failed[0].message})` : ''}${r.cancelled ? '; stopped when cancelled' : ''}.`;
    this.cdr.markForCheck();
  }

  // ───── Export ─────

  public OpenExportDialog(): void {
    const rows = this.DisplayedRows ?? this.VisibleRows;
    if (!rows.length) return;
    const data = rows.map(exportRow);
    const columns: ExportColumn[] = Object.keys(data[0]).map((name) => ({ name, displayName: name }));
    this.ExportDialogConfig = {
      data, columns, defaultFileName: `appeal-recommendations-${this.Year ?? ''}`, availableFormats: ['excel', 'csv', 'json'], defaultFormat: 'excel',
      showSamplingOptions: false, dialogTitle: `Export ${rows.length} Recommendation${rows.length === 1 ? '' : 's'}`,
    };
    this.ShowExportDialog = true;
    this.cdr.markForCheck();
  }

  public OnExportDialogClosed(_r: ExportDialogResult): void {
    this.ShowExportDialog = false;
    this.ExportDialogConfig = null;
    this.cdr.markForCheck();
  }

  // ───── Formatting for the header ─────

  public Money(v: number | null): string {
    if (v == null) return '—';
    const a = Math.abs(v);
    return a >= 1e9 ? `$${(v / 1e9).toFixed(2)}B` : a >= 1e6 ? `$${(v / 1e6).toFixed(1)}M` : `$${Math.round(v).toLocaleString('en-US')}`;
  }

  // ───── Internals ─────

  private recompute(): void {
    const filtered = applyFilters(this.AllRows, this.Filters);
    this.VisibleRows = this.Prefs.sortMode === 'av' ? [...filtered].sort((a, b) => (b.currentAV ?? 0) - (a.currentAV ?? 0) || (a.id < b.id ? -1 : 1)) : workOrderSort(filtered);
    this.DisplayedRows = null;
    this.Totals = totals(this.VisibleRows);
    this.publishAgentContext();
    this.cdr.markForCheck();
  }

  private updatePrefs(change: Partial<AppealRecPrefs>): void {
    this.Prefs = { ...this.Prefs, ...change };
    this.writePrefs();
    this.recompute();
  }

  private readPrefs(): AppealRecPrefs {
    try { return parsePrefs(UserInfoEngine.Instance.GetSetting(PREFS_KEY)); } catch { return parsePrefs(null); }
  }

  private writePrefs(): void {
    try { UserInfoEngine.Instance.SetSettingDebounced(PREFS_KEY, serializePrefs(this.Prefs)); } catch { /* a preference that does not save is not an error on screen */ }
  }

  private buildOptions(): void {
    const distinct = (vals: Array<string | null>): string[] => [...new Set(vals.filter((v): v is string => !!v))].sort((a, b) => a.localeCompare(b));
    this.TypeGroupOptions = [{ Value: null, Label: 'All types' }, ...distinct(this.AllRows.map((r) => r.typeGroup)).map((v) => ({ Value: v, Label: v }))];
    this.NeighborhoodOptions = [{ Value: null, Label: 'All neighborhoods' }, ...distinct(this.AllRows.map((r) => r.neighborhood)).map((v) => ({ Value: v, Label: v }))];
  }

  private async selectById(id: string): Promise<void> {
    this.pendingSubject = null;
    const row = this.AllRows.find((r) => r.id.toUpperCase() === id.toUpperCase());
    if (row) await this.select(row);
    else this.notifications.CreateSimpleNotification('That recommendation is not in the current list.', 'warning', 3500);
  }

  private async select(row: RecommendationListRow): Promise<void> {
    if (this.Selected?.id !== row.id) this.CardStatus = null;
    this.Selected = row;
    this.SlideInVisible = true;
    this.NoteDraft = row.note ?? '';
    this.NoteError = null;
    this.Reasoning = null;
    this.ReasoningError = null;
    this.Documents = [];
    this.DocumentsError = null;
    this.resetRecNote();
    this.ReasonPending = null;
    this.QueueDone = false;
    this.publishAgentContext();
    this.cdr.markForCheck();
    void this.loadRecNoteFor(row);
    const inFlight = this.prefetching.get(row.id);
    if (inFlight) await inFlight;
    // the rep may have moved on while this waited: never write one subject's reasoning under another (final review I3)
    if (this.Selected?.id !== row.id) return;
    const cached = this.cache.get(row.id);
    if (cached) {
      this.Reasoning = cached.reasoning;
      this.Documents = cached.documents;
    } else {
      await this.loadReasoning(row);
      await this.loadDocuments(row);
      if (this.Selected?.id === row.id && !this.ReasoningError && !this.DocumentsError) this.cache.set(row.id, { reasoning: this.Reasoning, documents: this.Documents });
    }
    this.cdr.markForCheck();
    void this.prefetchNext(row);
  }

  /** The members' documents: parcel IDs from the reasoning's member list, else the lead parcel alone. */
  private async loadDocuments(row: RecommendationListRow): Promise<void> {
    this.IsDocumentsLoading = true;
    this.cdr.markForCheck();
    try {
      const docs = await this.documentsFor(row, this.Reasoning);
      if (this.Selected?.id === row.id) this.Documents = docs;
    } catch (e) {
      if (this.Selected?.id === row.id) this.DocumentsError = e instanceof Error ? e.message : String(e);
    } finally {
      this.IsDocumentsLoading = false;
      this.cdr.markForCheck();
    }
  }

  private documentsFor(row: RecommendationListRow, reasoning: AppealReasoning | null): Promise<DocumentGroup[]> {
    const members = reasoning?.members.map((m) => ({ id: m.parcelId, num: m.parcelNumber ?? '' })) ?? [];
    const list = members.length ? members : row.leadParcelId ? [{ id: row.leadParcelId, num: row.parcelNumber ?? '' }] : [];
    return fetchSubjectDocuments(RunView.FromMetadataProvider(this.ProviderToUse), list.map((m) => m.id), new Map(list.map((m) => [m.id, m.num])));
  }

  /** Loads the next subject's reasoning and documents in the background, so moving on is instant (revision 1, O2). */
  private async prefetchNext(row: RecommendationListRow): Promise<void> {
    const next = nextRow(this.ScreenRows, row.id);
    if (!next || !next.leadParcelId || this.cache.has(next.id) || this.prefetching.has(next.id)) return;
    const leadParcelId = next.leadParcelId;
    const work = (async () => {
      try {
        const reasoning = await fetchParcelReasoning(RunView.FromMetadataProvider(this.ProviderToUse), leadParcelId, next.id);
        const documents = await this.documentsFor(next, reasoning);
        this.cache.set(next.id, { reasoning, documents });
      } catch { /* a prefetch that fails is simply not cached; the subject loads normally when opened */ }
      finally { this.prefetching.delete(next.id); }
    })();
    this.prefetching.set(next.id, work);
    await work;
  }

  private async move(delta: number): Promise<void> {
    const rows = this.ScreenRows;
    const i = rows.findIndex((r) => r.id === this.Selected?.id);
    const target = i >= 0 ? rows[i + delta] : rows[0];
    if (target) await this.OpenSubject(target);
  }

  /** Puts a Rep Rec (or its removal) on the row everywhere it appears, without a reload. */
  private patchDecision(id: string, decisionId: string | null, decision: RepRec | null, reason: string | null, doRecompute = true): void {
    const who = (this.ProviderToUse.CurrentUser as { Name?: string } | null)?.Name ?? null;
    const patch = (r: RecommendationListRow): RecommendationListRow => (r.id !== id ? r : {
      ...r, decisionId, decision, decisionReason: reason, decidedBy: decision ? who : null, decisionRuleVerdict: decision ? r.verdict : null,
      decisionDiffers: decision != null && decision !== r.recommendation, decisionRuleChanged: false,
    });
    this.AllRows = this.AllRows.map(patch);
    if (this.Selected?.id === id) this.Selected = patch(this.Selected);
    if (doRecompute) this.recompute();
  }

  private async loadReasoning(row: RecommendationListRow): Promise<void> {
    if (!row.leadParcelId) return;
    this.IsReasoningLoading = true;
    this.cdr.markForCheck();
    try {
      // read this recommendation, not whichever current one the parcel belongs to (final review M6)
      const r = await fetchParcelReasoning(RunView.FromMetadataProvider(this.ProviderToUse), row.leadParcelId, row.id);
      if (this.Selected?.id === row.id) this.Reasoning = r;
    } catch (e) {
      if (this.Selected?.id === row.id) this.ReasoningError = e instanceof Error ? e.message : String(e);
    } finally {
      this.IsReasoningLoading = false;
      this.cdr.markForCheck();
    }
  }

  private clearSelection(): void {
    this.Selected = null;
    this.SlideInVisible = false;
    this.ReasonPending = null;
    this.Reasoning = null;
    this.publishAgentContext();
    this.cdr.markForCheck();
  }

  // ───── The Card link: our held copy, else the county's search page (held-card.ts) ─────

  /** The browser seams of the Card link; a test replaces this. */
  protected cardDeps(): HeldCardDeps { return browserCardDeps(this.ProviderToUse); }

  /** Opens one parcel's card. Call it inside the click: the tab must open before the read, or the browser blocks it. */
  public async OpenCard(gis: string | null, subjectId: string | null = this.Selected?.id ?? null): Promise<void> {
    const r = await openCard(this.cardDeps(), gis);
    // the answer belongs to the subject it was asked for; one that arrives after the rep moved on is dropped
    if (this.Selected && this.Selected.id !== subjectId) return;
    this.CardStatus = r.message;
    this.cdr.markForCheck();
  }

  /** The Card control of a grid row. The row click that follows opens the drawer, where the result shows. */
  public async OnCardClicked(row: RecommendationListRow): Promise<void> {
    await this.OpenCard(row.cardGis, row.id);
  }

  // ───── Appeal Rec Notes (part 3) ─────

  private resetRecNote(): void {
    this.RecNote = null; this.RecNoteError = null; this.RecNoteStatus = null; this.RecNoteEditing = false;
    this.RecNoteDraft = ''; this.RedraftInstruction = ''; this.RecNoteBuiltFromOpen = false;
  }

  private async loadRecNoteFor(row: RecommendationListRow): Promise<void> {
    if (!row.recNote.id) return;
    try {
      const d = await this.recNoteApi.load(this.ProviderToUse, row.recNote.id);
      if (this.Selected?.id === row.id) this.RecNote = d;
    } catch (e) {
      if (this.Selected?.id === row.id) this.RecNoteError = e instanceof Error ? e.message : String(e);
    }
    this.cdr.markForCheck();
  }

  public EditRecNote(): void {
    this.RecNoteDraft = this.RecNote?.text ?? '';
    this.RecNoteEditing = true;
    this.cdr.markForCheck();
  }

  public CancelRecNoteEdit(): void {
    this.RecNoteEditing = false;
    this.cdr.markForCheck();
  }

  public async SaveRecNote(): Promise<void> {
    if (!this.RecNote) return;
    await this.runRecNote(async () => { this.applyRecNote(await this.recNoteApi.saveEdit(this.ProviderToUse, this.RecNote!.id, this.RecNoteDraft)); this.RecNoteEditing = false; });
  }

  public async RevertRecNote(): Promise<void> {
    if (!this.RecNote) return;
    await this.runRecNote(async () => this.applyRecNote(await this.recNoteApi.revert(this.ProviderToUse, this.RecNote!.id)));
  }

  /** One model call on the server; the server's checker governs, and a failed draft comes back as the template note. */
  public async RedraftRecNote(): Promise<void> {
    const row = this.Selected;
    if (!row) return;
    await this.runRecNote(async () => {
      const r = await this.recNoteApi.redraft(this.ProviderToUse, row.id, this.RedraftInstruction || null);
      const id = row.recNote.id ?? (await this.recNoteApi.findId(this.ProviderToUse, row.id));
      const d = id ? await this.recNoteApi.load(this.ProviderToUse, id) : null;
      if (this.Selected?.id !== row.id) return;
      if (d) this.applyRecNote(d);
      this.RecNoteStatus = r.origin === 'template' ? 'Redrafted as the template: the draft did not pass the checker.' : 'Redrafted.';
      this.RedraftInstruction = '';
    });
  }

  private async runRecNote(work: () => Promise<void>): Promise<void> {
    this.IsRecNoteBusy = true; this.RecNoteError = null; this.RecNoteStatus = null;
    this.cdr.markForCheck();
    try { await work(); } catch (e) { this.RecNoteError = e instanceof Error ? e.message : String(e); }
    finally { this.IsRecNoteBusy = false; this.cdr.markForCheck(); }
  }

  /** The note on the open subject and on its row everywhere it appears, without a reload. */
  private applyRecNote(d: RecNoteDetail): void {
    const id = this.Selected?.id;
    if (!id) return;
    this.RecNote = d;
    const recNote = { id: d.id, text: d.text, origin: d.origin, factsChanged: d.factsChanged };
    const patch = (r: RecommendationListRow): RecommendationListRow => (r.id === id ? { ...r, recNote } : r);
    this.AllRows = this.AllRows.map(patch);
    this.Selected = patch(this.Selected!);
    this.recompute();
    this.publishAgentContext();
  }

  /** Puts a saved note on the row everywhere it appears, without a reload. */
  private applyNote(id: string, noteId: string | null, note: string | null): void {
    const patch = (r: RecommendationListRow): RecommendationListRow => (r.id === id ? { ...r, noteId, note } : r);
    this.AllRows = this.AllRows.map(patch);
    if (this.Selected?.id === id) this.Selected = patch(this.Selected);
    this.recompute();
  }

  private filterSummary(): string {
    const parts = [`Auto Rec ${this.Prefs.recommendations.join(', ')}`];
    if (this.Prefs.undecided) parts.push('no Rep Rec yet');
    if (this.Prefs.differs) parts.push('Rep Rec differs');
    if (this.Prefs.ruleChanged) parts.push('Auto Rec changed since');
    if (this.Prefs.typeDisagrees) parts.push('type sources disagree');
    if (this.Prefs.priorAppeal !== 'any') parts.push(this.Prefs.priorAppeal === 'appealed' ? 'appealed last year' : 'not appealed last year');
    if (this.Prefs.typeGroup) parts.push(`type ${this.Prefs.typeGroup}`);
    if (this.Prefs.neighborhood) parts.push(`neighborhood ${this.Prefs.neighborhood}`);
    if (this.Prefs.hasNote) parts.push('with a note');
    if (this.SearchTerm.trim()) parts.push(`search "${this.SearchTerm.trim()}"`);
    return parts.join('; ');
  }

  private publishAgentContext(): void {
    this.navigationService.SetAgentContext(this, buildAgentContext({ year: this.Year, all: this.AllRows, shown: this.VisibleRows, selected: this.Selected, filterSummary: this.filterSummary() }));
  }

  private buildAgentTools(): AgentClientTool[] {
    return [{
      Name: 'OpenRecommendation',
      Description: 'Open one subject of the Appeal Recommendation list by its place in the work order (1 = first). View-only: it opens the reasoning, it changes nothing.',
      ParameterSchema: { type: 'object', properties: { workOrder: { type: 'number' } }, required: ['workOrder'] },
      Handler: async (params) => {
        const n = Number(params['workOrder']);
        const row = this.AllRows.find((r) => r.workOrder === n);
        if (!row) return { Success: false, ErrorMessage: `No subject has work-order place ${String(params['workOrder'])}.` };
        await this.OpenSubject(row);
        return { Success: true };
      },
    }];
  }
}
