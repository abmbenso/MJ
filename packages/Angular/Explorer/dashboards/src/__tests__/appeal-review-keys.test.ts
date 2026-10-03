import { describe, it, expect } from 'vitest';
import { keyAction, SubjectCache, isTypingTarget } from '../AppealRecommendations/appeal-review-keys';

describe('isTypingTarget (final review I2)', () => {
  it('text fields type; checkboxes, radios and buttons do not', () => {
    // this file runs in node: element-shaped objects stand in for DOM elements (isTypingTarget reads tagName, type, isContentEditable)
    const el = (tag: string, type?: string) => ({ tagName: tag.toUpperCase(), type: type ?? '', isContentEditable: false }) as unknown as EventTarget;
    expect(isTypingTarget(el('textarea'))).toBe(true);
    expect(isTypingTarget(el('input', 'text'))).toBe(true);
    expect(isTypingTarget(el('input', 'search'))).toBe(true);
    expect(isTypingTarget(el('select'))).toBe(true);
    expect(isTypingTarget(el('input', 'checkbox'))).toBe(false);
    expect(isTypingTarget(el('input', 'radio'))).toBe(false);
    expect(isTypingTarget(el('button'))).toBe(false);
    expect(isTypingTarget(null)).toBe(false);
  });
});

describe('keyAction', () => {
  it('maps the review keys only in review mode, and the verification keys always', () => {
    expect(keyAction('y', true)).toEqual({ kind: 'decide', decision: 'Yes' });
    expect(keyAction('N', true)).toEqual({ kind: 'decide', decision: 'No' });
    expect(keyAction('m', true)).toEqual({ kind: 'decide', decision: 'Maybe' });
    expect(keyAction('y', false)).toBeNull();
    expect(keyAction('j', true)).toEqual({ kind: 'next' });
    expect(keyAction('k', true)).toEqual({ kind: 'previous' });
    expect(keyAction('u', true)).toEqual({ kind: 'undo' });
    expect(keyAction('c', false)).toEqual({ kind: 'card' });
    expect(keyAction('d', false)).toEqual({ kind: 'documents' });
    expect(keyAction('a', false)).toEqual({ kind: 'analyze' });
    expect(keyAction('?', false)).toEqual({ kind: 'help' });
    expect(keyAction('Escape', false)).toEqual({ kind: 'close' });
    expect(keyAction('x', true)).toBeNull();
  });
});

describe('SubjectCache', () => {
  it('keeps the last ten entries and forgets the oldest', () => {
    const c = new SubjectCache<number>(10);
    for (let i = 0; i < 12; i++) c.set('k' + i, i);
    expect(c.get('k0')).toBeUndefined();
    expect(c.get('k1')).toBeUndefined();
    expect(c.get('k11')).toBe(11);
    expect(c.size).toBe(10);
  });
});
