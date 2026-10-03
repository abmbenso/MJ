/**
 * @fileoverview The Appeal Recommendation drawer's keys and its prefetch cache (plan 2026-10-03, revision 1: G3, O2, O3).
 * Pure: the dashboard decides what a key does to the screen; this decides which action a key means.
 */
import type { RepRec } from './appeal-recommendation-list';

export type KeyAction =
  | { kind: 'decide'; decision: RepRec }
  | { kind: 'next' } | { kind: 'previous' } | { kind: 'undo' }
  | { kind: 'card' } | { kind: 'documents' } | { kind: 'analyze' } | { kind: 'help' } | { kind: 'close' };

/** The action a key means. Y / N / M / J / K / U act only in review mode; C, D, A, ? and Escape always. Null for any other key. */
export function keyAction(key: string, reviewMode: boolean): KeyAction | null {
  if (key === 'Escape') return { kind: 'close' };
  const k = key.length === 1 ? key.toLowerCase() : key;
  if (reviewMode) {
    if (k === 'y') return { kind: 'decide', decision: 'Yes' };
    if (k === 'n') return { kind: 'decide', decision: 'No' };
    if (k === 'm') return { kind: 'decide', decision: 'Maybe' };
    if (k === 'j') return { kind: 'next' };
    if (k === 'k') return { kind: 'previous' };
    if (k === 'u') return { kind: 'undo' };
  }
  if (k === 'c') return { kind: 'card' };
  if (k === 'd') return { kind: 'documents' };
  if (k === 'a') return { kind: 'analyze' };
  if (k === '?') return { kind: 'help' };
  return null;
}

/** Input types that take no typed text: a key aimed at one (the Review mode checkbox, say) must still act (final review I2). */
const NON_TEXT_INPUTS = new Set(['checkbox', 'radio', 'button', 'submit', 'reset', 'range', 'color', 'file', 'image']);

/** True when the key went to a field the user is typing in: such keys type text and never act. */
export function isTypingTarget(target: EventTarget | null | undefined): boolean {
  if (!target || typeof (target as HTMLElement).tagName !== 'string') return false;
  const el = target as HTMLElement;
  const tag = el.tagName.toUpperCase();
  if (tag === 'INPUT') return !NON_TEXT_INPUTS.has(((el as HTMLInputElement).type || 'text').toLowerCase());
  return tag === 'TEXTAREA' || tag === 'SELECT' || el.isContentEditable === true;
}

/** A small most-recently-set cache: the last N subjects' reasoning and documents, so moving on is instant. */
export class SubjectCache<T> {
  private map = new Map<string, T>();
  constructor(private readonly capacity: number) {}
  public get size(): number { return this.map.size; }
  public has(key: string): boolean { return this.map.has(key); }
  public get(key: string): T | undefined { return this.map.get(key); }
  public set(key: string, value: T): void {
    this.map.delete(key);
    this.map.set(key, value);
    while (this.map.size > this.capacity) this.map.delete(this.map.keys().next().value as string);
  }
}
