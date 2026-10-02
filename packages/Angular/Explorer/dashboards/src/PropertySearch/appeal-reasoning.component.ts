import { ChangeDetectionStrategy, Component, Input } from '@angular/core';
import { CommonModule } from '@angular/common';
import { SharedGenericModule } from '@memberjunction/ng-shared-generic';
import { AppealReasoning, ReasoningLine, ReasoningSignal } from './appeal-reasoning';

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

  public TrackSignal(_i: number, s: ReasoningSignal): string { return s.code; }
  public TrackLine(_i: number, l: ReasoningLine): string { return l.code; }
}
