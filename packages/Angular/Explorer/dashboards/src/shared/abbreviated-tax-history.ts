/**
 * Abbreviated county Tax History Reports.
 *
 * Marion County issues some Tax History Reports in an abbreviated form: no deed lines and
 * no "PRIOR TAX PAYMENT INFORMATION" section at all. Such a report yields a single year row
 * that looks like a complete history but is not -- of the 96 found on 2026-12-24, every
 * parcel had an assessment on record before the report's year. The fetcher marks the source
 * document with an extraction note that opens with the words below; any screen that shows a
 * parcel's year-by-year tax history must say so when the note is present, or a one-year
 * history reads as a new parcel.
 *
 * A genuinely new parcel is not marked: its report has the section heading with nothing
 * under it.
 */

/** The opening words of the note the fetcher writes on an abbreviated report's source document. */
const ABBREVIATED_NOTE_PREFIX = 'Abbreviated county report:';

const TAX_HISTORY_DOCUMENT_TYPE = 'TaxHistoryReport';

/** What the reader is told. One wording for every screen. */
export const ABBREVIATED_TAX_HISTORY_WARNING =
  "The county's tax history report for this parcel is its abbreviated form, with no prior-years section. " +
  "Earlier years are missing from this history, not absent from the parcel's record.";

/** The two fields of a Source Documents row this check reads. */
export interface TaxHistoryDocumentNote {
  DocumentType?: string | null;
  ExtractionNotes?: string | null;
}

/** The warning to show for a parcel, given the source documents behind its history; null when none is abbreviated. */
export function abbreviatedTaxHistoryWarning(documents: TaxHistoryDocumentNote[]): string | null {
  const abbreviated = documents.some(
    (d) => d.DocumentType === TAX_HISTORY_DOCUMENT_TYPE && (d.ExtractionNotes ?? '').startsWith(ABBREVIATED_NOTE_PREFIX)
  );
  return abbreviated ? ABBREVIATED_TAX_HISTORY_WARNING : null;
}

/** The distinct source-document ids behind a parcel's Tax History Years rows, in first-seen order. */
export function taxHistoryDocumentIDs(rows: { TaxHistorySourceDocumentID?: string | null }[]): string[] {
  const ids: string[] = [];
  for (const row of rows) {
    const id = row.TaxHistorySourceDocumentID;
    if (id && !ids.includes(id)) ids.push(id);
  }
  return ids;
}
