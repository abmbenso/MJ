import { ChangeDetectionStrategy, Component, EventEmitter, Input, Output } from '@angular/core';
import { AgGridAngular } from 'ag-grid-angular';
import { AllCommunityModule, ColDef, GridApi, GridOptions, GridReadyEvent, ModuleRegistry, RowClickedEvent, Theme, themeAlpine } from 'ag-grid-community';
import { MJEmptyStateComponent } from '@memberjunction/ng-ui-components';
import { RecommendationListRow } from './appeal-recommendation-list';
import { AppealRecColumn, DEFAULT_VISIBLE_COLUMNS, columnsForYear } from './appeal-recommendations-view';

// Register AG Grid community modules once (idempotent across grids in the bundle), as Property Search does.
ModuleRegistry.registerModules([AllCommunityModule]);

/**
 * Presentational grid for the Appeal Recommendation screen: sorting, column filters and column visibility. It reports
 * the rows it displays (after its own column filters and sort) so the host exports exactly what is on screen.
 */
@Component({
  standalone: true,
  selector: 'mj-appeal-recommendations-grid',
  imports: [AgGridAngular, MJEmptyStateComponent],
  templateUrl: './appeal-recommendations-grid.component.html',
  styleUrls: ['./appeal-recommendations-grid.component.css'],
  changeDetection: ChangeDetectionStrategy.OnPush,
})
export class AppealRecommendationsGridComponent {
  @Input()
  set Rows(value: RecommendationListRow[]) {
    this._rows = value ?? [];
    this.gridApi?.setGridOption('rowData', this._rows);
  }
  get Rows(): RecommendationListRow[] { return this._rows; }
  private _rows: RecommendationListRow[] = [];

  @Input()
  set VisibleColumnKeys(value: string[]) {
    this._visible = new Set(value?.length ? value : DEFAULT_VISIBLE_COLUMNS);
    this.applyColumnVisibility();
  }
  get VisibleColumnKeys(): string[] { return [...this._visible]; }
  private _visible = new Set<string>(DEFAULT_VISIBLE_COLUMNS);

  /** The assessment year on screen: names the value headers ("2026 AV"). */
  @Input()
  set Year(value: number | null) {
    this._year = value ?? null;
    this.columns = columnsForYear(this._year);
    this.ColumnDefs = this.buildColumnDefs();
    this.gridApi?.setGridOption('columnDefs', this.ColumnDefs);
  }
  get Year(): number | null { return this._year; }
  private _year: number | null = null;
  private columns: AppealRecColumn[] = columnsForYear(null);

  @Output() RowClicked = new EventEmitter<RecommendationListRow>();
  /** The Card control in a row was clicked (emitted inside the click, so the listener may open a tab). */
  @Output() CardClicked = new EventEmitter<RecommendationListRow>();
  /** The displayed rows, in displayed order, after every filter and sort change. */
  @Output() DisplayedRowsChanged = new EventEmitter<RecommendationListRow[]>();

  private gridApi: GridApi<RecommendationListRow> | null = null;

  public Theme: Theme = themeAlpine.withParams({
    backgroundColor: 'var(--mj-bg-surface)', foregroundColor: 'var(--mj-text-primary)', textColor: 'var(--mj-text-primary)',
    borderColor: 'var(--mj-border-default)', chromeBackgroundColor: 'var(--mj-bg-surface-card)', headerBackgroundColor: 'var(--mj-bg-surface-card)',
    headerTextColor: 'var(--mj-text-secondary)', cellTextColor: 'var(--mj-text-primary)', subtleTextColor: 'var(--mj-text-muted)',
    dataBackgroundColor: 'var(--mj-bg-surface)', oddRowBackgroundColor: 'var(--mj-bg-surface-card)',
    rowHoverColor: 'var(--mj-bg-surface-hover)', selectedRowBackgroundColor: 'color-mix(in srgb, var(--mj-brand-primary) 10%, var(--mj-bg-surface))',
    accentColor: 'var(--mj-brand-primary)', borderRadius: 'var(--mj-radius-sm)', browserColorScheme: 'inherit',
  });

  public GridOptions: GridOptions<RecommendationListRow> = {
    rowHeight: 36, headerHeight: 40, suppressCellFocus: true, enableCellTextSelection: true, tooltipShowDelay: 300,
    getRowId: (p) => p.data.id,
    onModelUpdated: () => this.emitDisplayed(),
  };

  public DefaultColDef: ColDef<RecommendationListRow> = { sortable: true, resizable: true, minWidth: 80, floatingFilter: false };

  public ColumnDefs: ColDef<RecommendationListRow>[] = this.buildColumnDefs();

  private buildColumnDefs(): ColDef<RecommendationListRow>[] {
    return this.columns.map((c) => ({ ...c.colDef, hide: !this._visible.has(c.key) }));
  }

  public OnGridReady(e: GridReadyEvent<RecommendationListRow>): void {
    this.gridApi = e.api;
    this.gridApi.setGridOption('rowData', this._rows);
    this.applyColumnVisibility();
    this.emitDisplayed();
  }

  public OnRowClicked(e: RowClickedEvent<RecommendationListRow>): void {
    if (!e.data) return;
    const target = e.event?.target;
    if (target instanceof Element && target.closest('[data-card-gis]')) this.CardClicked.emit(e.data);
    this.RowClicked.emit(e.data);
  }

  private emitDisplayed(): void {
    if (!this.gridApi) return;
    const rows: RecommendationListRow[] = [];
    this.gridApi.forEachNodeAfterFilterAndSort((n) => { if (n.data) rows.push(n.data); });
    this.DisplayedRowsChanged.emit(rows);
  }

  private applyColumnVisibility(): void {
    if (!this.gridApi) return;
    for (const c of this.columns) this.gridApi.setColumnsVisible([c.key], this._visible.has(c.key));
  }
}
