import { describe, it, expect } from 'vitest';
import { readFileSync } from 'node:fs';
import { join } from 'node:path';
import { renderComponentFixture, queryAll } from '@memberjunction/ng-test-utils';
import { AppealReasoningComponent } from './appeal-reasoning.component';
import { buildReasoning, AppealReasoning } from './appeal-reasoning';

/**
 * DOM coverage for <mj-appeal-reasoning> (standalone, presentational): it renders what it is given and has no data
 * access. The view model is built from REAL rows (the fixture of appeal-reasoning.test.ts: a provisional two-parcel
 * group, Appeal, two supporting grounds, two contrary items).
 */
type Row = Record<string, unknown>;
const fx = JSON.parse(readFileSync(join(process.cwd(), 'src', '__tests__', 'fixtures', 'appeal-reasoning-provisional-pair.json'), 'utf8')) as {
  rec: Row; signals: Row[]; members: Row[]; parcels: Row[]; triage: Row; lines: Row[]; evidence: Row[];
};
const reasoning: AppealReasoning = buildReasoning('02EDE335-666C-453B-8CF5-9C62039F9C05', fx.rec, fx.signals, fx.members, fx.parcels, fx.triage, fx.lines, fx.evidence);

const render = (inputs: Partial<AppealReasoningComponent>) => renderComponentFixture(AppealReasoningComponent, { imports: [AppealReasoningComponent], inputs });
const text = (fixture: { nativeElement: unknown }): string => ((fixture.nativeElement as HTMLElement).textContent ?? '').replace(/\s+/g, ' ');

describe('AppealReasoningComponent (DOM)', () => {
  it('shows the verdict, the rule that produced it and the group it covers', () => {
    const fixture = render({ Reasoning: reasoning });
    expect(queryAll(fixture, '[data-testid="ar-verdict"]').map((e) => (e.textContent ?? '').trim())).toEqual(['Appeal']);
    expect(text(fixture)).toContain('Medium confidence');
    expect(text(fixture)).toContain('rule signals-v2-2026-10-02');
    expect(text(fixture)).toContain('2 parcels, one recommendation');
  });

  it('multiplies the economics out, factor by factor', () => {
    const fixture = render({ Reasoning: reasoning });
    const econ = (queryAll(fixture, '[data-testid="ar-economics"]')[0].textContent ?? '').replace(/\s+/g, ' ');
    expect(econ).toContain('$598,414 × 77% × 72% = $334,540 expected');
    expect(econ).toContain('$94,803 at the lower likelihood');
  });

  it('lists support and the weight against as separate sections', () => {
    const fixture = render({ Reasoning: reasoning });
    expect(queryAll(fixture, '[data-testid="ar-support"] .ar-line').length).toBe(2);
    expect(queryAll(fixture, '[data-testid="ar-against"] .ar-line').length).toBe(2);
    expect((queryAll(fixture, '[data-testid="ar-support"]')[0].textContent ?? '')).toContain('10 of 36');
    expect((queryAll(fixture, '[data-testid="ar-against"]')[0].textContent ?? '')).toContain('light');
  });

  it('lists all eleven signals, each with its result in words', () => {
    const fixture = render({ Reasoning: reasoning });
    expect(queryAll(fixture, '[data-testid="ar-signals"] details').length).toBe(11);
    expect(queryAll(fixture, '.ar-pill--yes').length).toBe(2);
  });

  it('lists under each signal what it read: ten comparable assessments under S1, the fifteen closest board decisions under S7', () => {
    const fixture = render({ Reasoning: reasoning });
    expect(queryAll(fixture, '[data-testid="ar-evidence-S1"] tbody tr').length).toBe(10);
    expect(queryAll(fixture, '[data-testid="ar-evidence-S7"] tbody tr').length).toBe(15);
    expect((queryAll(fixture, '[data-testid="ar-evidence-S1"]')[0].textContent ?? '')).toContain('227 W MICHIGAN ST');
    expect(text(fixture)).toMatch(/15 of \d+ board decisions shown: the closest in size and vintage first\./);
    expect(queryAll(fixture, '[data-testid="ar-evidence-S2"]').length).toBe(0);   // S2 was not read: no list
  });

  it('carries the confidentiality caution on sale evidence only', () => {
    const fixture = render({ Reasoning: reasoning });
    const cautions = queryAll(fixture, '.ar-caution').map((e) => (e.textContent ?? '').trim());
    expect(cautions.length).toBe(1);
    expect(cautions[0]).toContain('IC 6-1.1-35-9');
  });

  it('shows what the board accepted on the like property listed under S7: each stated basis, how many times, and where that evidence is', () => {
    const fixture = render({ Reasoning: reasoning });
    const items = queryAll(fixture, '[data-testid="ar-what-worked"] li').map((e) => (e.textContent ?? '').replace(/\s+/g, ' ').trim());
    expect(items.length).toBe(3);
    expect(items[0]).toContain('Income');
    expect(items[0]).toContain('11');
    expect(items[0]).toContain('rent rolls');
    expect((queryAll(fixture, '[data-testid="ar-what-worked"]')[0].textContent ?? '')).toContain('15 closest board reductions');
  });

  it('lists the board\'s stated basis and its own words beside each decision under S7', () => {
    const fixture = render({ Reasoning: reasoning });
    const first = queryAll(fixture, '[data-testid="ar-evidence-S7"] tbody tr')[0];
    expect(first.textContent ?? '').toContain('Income');
    expect(first.textContent ?? '').toContain('capitalized value derived from income');
    expect(queryAll(fixture, '[data-testid="ar-evidence-S1"] thead th').map((e) => e.textContent ?? '').join('|')).not.toContain('Stated basis');
  });

  it('shows no what-has-worked block when no board decision is listed', () => {
    const fixture = render({ Reasoning: { ...reasoning, whatHasWorked: null } });
    expect(queryAll(fixture, '[data-testid="ar-what-worked"]').length).toBe(0);
  });

  it('says so plainly when there is no recommendation', () => {
    expect(text(render({ Reasoning: null }))).toContain('No appeal recommendation for this parcel');
  });

  it('shows a load failure as a failure, never as "no recommendation"', () => {
    const t = text(render({ Reasoning: null, Error: 'boom' }));
    expect(t).toContain('could not be loaded: boom');
    expect(t).not.toContain('No appeal recommendation');
  });
});
