/**
 * @fileoverview The supporting documents of one subject, for the Appeal Recommendation drawer (spec 2026-10-03 §5.6):
 * every member parcel's record cards, tax history, Form 11 notices, Form 115s, board outcomes, IBTR decisions and sales,
 * read from the virtual entity "Parcel Source Documents" (view indiana_tax.vwParcelSourceDocument). Pure grouping plus
 * one thin read that fails loudly.
 */
import { RunView } from '@memberjunction/core';
import { reasoningRows } from '../PropertySearch/appeal-reasoning';

export const PARCEL_SOURCE_DOCUMENTS_ENTITY = 'Parcel Source Documents';
/** A nine-parcel group with a decade of cards each stays far under this; the cap is a tripwire. */
export const DOCUMENTS_MAX_ROWS = 2000;
export const DOCUMENT_ROLE_ORDER = ['Record card', 'Form 11 notice', 'Form 115', 'Board outcome', 'IBTR decision', 'Sale', 'Tax history'];

export interface DocumentItem { parcelNumber: string | null; year: number | null; title: string; date: string | null; url: string | null; }
export interface DocumentGroup { role: string; items: DocumentItem[]; }

export interface DocumentRow { ParcelID: string; Role: string; RoleYear: number | null; Title: string | null; DocumentDate: string | null; SourceURL: string | null; }
const GUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

/** Every document of the parcels given, grouped by role in a fixed order, newest first within a group. */
export async function fetchSubjectDocuments(rv: RunView, parcelIds: string[], parcelNumberById: Map<string, string>): Promise<DocumentGroup[]> {
  if (!parcelIds.length) return [];
  for (const id of parcelIds) if (!GUID_RE.test(id)) throw new Error(`Appeal Recommendation: '${id.slice(0, 40)}' is not a parcel ID`);
  const res = await rv.RunView<Record<string, unknown>>({
    EntityName: PARCEL_SOURCE_DOCUMENTS_ENTITY, ExtraFilter: `ParcelID IN (${parcelIds.map((id) => `'${id}'`).join(', ')})`,
    MaxRows: DOCUMENTS_MAX_ROWS, ResultType: 'simple',
  });
  const rows: DocumentRow[] = reasoningRows(PARCEL_SOURCE_DOCUMENTS_ENTITY, res, DOCUMENTS_MAX_ROWS).map((r) => ({
    ParcelID: String(r['ParcelID']), Role: String(r['Role']), RoleYear: r['RoleYear'] == null ? null : Number(r['RoleYear']),
    Title: r['Title'] == null ? null : String(r['Title']), DocumentDate: r['DocumentDate'] == null ? null : String(r['DocumentDate']),
    SourceURL: r['SourceURL'] == null ? null : String(r['SourceURL']),
  }));
  return groupDocuments(rows, parcelNumberById);
}

/** Pure: rows -> groups. Parcel numbers are matched whatever the ID's letter case. */
export function groupDocuments(rows: DocumentRow[], parcelNumberById: Map<string, string>): DocumentGroup[] {
  const numbers = new Map([...parcelNumberById].map(([k, v]) => [k.toUpperCase(), v]));
  const byRole = new Map<string, DocumentItem[]>();
  for (const r of rows) {
    const item: DocumentItem = { parcelNumber: numbers.get(String(r.ParcelID).toUpperCase()) ?? null, year: r.RoleYear == null ? null : Number(r.RoleYear),
      title: r.Title ?? r.Role, date: r.DocumentDate == null ? null : String(r.DocumentDate).slice(0, 10), url: r.SourceURL ?? null };
    byRole.set(r.Role, [...(byRole.get(r.Role) ?? []), item]);
  }
  const rank = (role: string): number => { const i = DOCUMENT_ROLE_ORDER.indexOf(role); return i < 0 ? DOCUMENT_ROLE_ORDER.length : i; };
  return [...byRole.entries()]
    .sort((a, b) => rank(a[0]) - rank(b[0]) || a[0].localeCompare(b[0]))
    .map(([role, items]) => ({ role, items: items.sort((a, b) => (b.year ?? 0) - (a.year ?? 0) || (b.date ?? '').localeCompare(a.date ?? '')) }));
}
