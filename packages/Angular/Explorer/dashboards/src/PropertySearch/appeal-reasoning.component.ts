import { ChangeDetectionStrategy, Component, Input } from '@angular/core';
import { CommonModule } from '@angular/common';
import { SharedGenericModule } from '@memberjunction/ng-shared-generic';
import { AppealReasoning, ReasoningEvidence, ReasoningLine, ReasoningSignal } from './appeal-reasoning';

/**
 * Presentational: the reasoning behind one appeal recommendation -- the verdict and what produced it, the ask, the
 * economics multiplied out, the graded support, the separate weight against, and all eleven signals with what each
 * read. Receives everything via @Input (guides/DASHBOARD_BEST_PRACTICES.md "Presentational Components"); the fetch
 * lives in appeal-reasoning.ts and is owned by the host dashboard. Used inside Property Search's parcel detail panel
 * and Owner Prospects' reasoning slide-in.
 *
 * Practitioner only. Read-only: there is no control here that changes a recommendation.
 */
@Component({
  selector: 'mj-appeal-reasoning',
  standalone: true,
  imports: [CommonModule, SharedGenericModule],
  templateUrl: './appeal-reasoning.component.html',
  styleUrls: ['./appeal-reasoning.component.css'],
  changeDetection: ChangeDetectionStrategy.OnPush,
})
export class AppealReasoningComponent {
  /** The view model; null with IsLoading false and no Error means the parcel has no current recommendation. */
  @Input() Reasoning: AppealReasoning | null = null;
  @Input() IsLoading = false;
  @Input() Error: string | null = null;

  public Money(v: number | null): string {
    return v == null ? '—' : '$' + Math.round(v).toLocaleString('en-US');
  }

  public Percent(v: number | null, digits = 0): string {
    return v == null ? '—' : (v * 100).toFixed(digits) + '%';
  }

  public Day(iso: string | null): string {
    return iso ? iso.slice(0, 10) : '—';
  }

  public VerdictClass(verdict: string): string {
    return verdict === 'Appeal' ? 'ar-verdict ar-verdict--appeal' : verdict === 'Consider' ? 'ar-verdict ar-verdict--consider' : 'ar-verdict ar-verdict--no';
  }

  public ResultClass(s: ReasoningSignal): string {
    return s.result === 'Supports' ? 'ar-pill ar-pill--yes' : s.result === 'Points the other way' ? 'ar-pill ar-pill--contra' : s.result === 'Not available' ? 'ar-pill ar-pill--na' : 'ar-pill ar-pill--no';
  }

  /** Five boxes for a support grade (1-5); the against weights are shown as a number. */
  public GradeBoxes(line: ReasoningLine): boolean[] {
    return [1, 2, 3, 4, 5].map((n) => n <= line.grade);
  }

  public EvidenceHeading(kind: string): string {
    return kind === 'assessment-comp' ? 'Comparable parcel' : kind === 'sale-comp' ? 'Comparable sale' : kind === 'board-decision' ? 'Decided property' : kind === 'own-sale' ? 'Own sale' : 'Own determination';
  }

  public AmountHeading(kind: string): string {
    return kind === 'assessment-comp' ? 'Assessed value' : kind === 'sale-comp' || kind === 'own-sale' ? 'Sale price' : 'Determined value';
  }

  /** "$62.00/SF", "$177,976/unit": cents for a per-square-foot figure, whole dollars otherwise. */
  public PerUnit(v: number | null, unit: string | null): string {
    if (v == null) return '—';
    const perSF = unit === '$/SF';
    return '$' + v.toLocaleString('en-US', { minimumFractionDigits: perSF ? 2 : 0, maximumFractionDigits: perSF ? 2 : 0 }) + (unit ? '/' + unit.slice(2) : '');
  }

  public Size(e: ReasoningEvidence): string {
    return e.denominator == null ? '—' : Math.round(e.denominator).toLocaleString('en-US') + (e.unit ? ' ' + e.unit.slice(2) : '');
  }

  /** "Income, Vacancy"; "none stated" for an agenda note with no basis; a dash where the decision has no agenda note. */
  public BasisLabels(e: ReasoningEvidence): string {
    if (e.bases.length) return e.bases.map((b) => b.label).join(', ');
    return e.basisText != null ? 'none stated' : '—';
  }

  public TrackSignal(_i: number, s: ReasoningSignal): string { return s.code; }
  public TrackLine(_i: number, l: ReasoningLine): string { return l.code; }
}
