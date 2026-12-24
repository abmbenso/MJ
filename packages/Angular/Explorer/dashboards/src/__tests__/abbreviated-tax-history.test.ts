import { describe, it, expect } from 'vitest';
import {
  ABBREVIATED_TAX_HISTORY_WARNING,
  abbreviatedTaxHistoryWarning,
  taxHistoryDocumentIDs,
} from '../shared/abbreviated-tax-history';

// Every id and note below is invented; only the note's opening words follow the
// text the Marion fetcher writes on an abbreviated Tax History Report.
const ABBREVIATED_NOTE =
  "Abbreviated county report: it has no PRIOR TAX PAYMENT INFORMATION section, so only the report's own year is present. " +
  'The absence of earlier years here is not evidence that the parcel has no earlier history.';

describe('abbreviatedTaxHistoryWarning', () => {
  it('warns when the tax history report carries the abbreviated-report note', () => {
    const warning = abbreviatedTaxHistoryWarning([{ DocumentType: 'TaxHistoryReport', ExtractionNotes: ABBREVIATED_NOTE }]);
    expect(warning).toBe(ABBREVIATED_TAX_HISTORY_WARNING);
    expect(warning).toContain('missing from this history');
  });

  it('also recognises the note with the hand-marking date appended', () => {
    expect(abbreviatedTaxHistoryWarning([{ DocumentType: 'TaxHistoryReport', ExtractionNotes: `${ABBREVIATED_NOTE} Marked 2026-12-24.` }])).toBe(
      ABBREVIATED_TAX_HISTORY_WARNING
    );
  });

  it('does not warn for a report with no note', () => {
    expect(abbreviatedTaxHistoryWarning([{ DocumentType: 'TaxHistoryReport', ExtractionNotes: null }])).toBeNull();
    expect(abbreviatedTaxHistoryWarning([{ DocumentType: 'TaxHistoryReport' }])).toBeNull();
  });

  it('does not warn for some other note on the report', () => {
    expect(abbreviatedTaxHistoryWarning([{ DocumentType: 'TaxHistoryReport', ExtractionNotes: 'Scanned copy; page 2 rotated.' }])).toBeNull();
  });

  it('ignores the note on a document that is not a tax history report', () => {
    expect(abbreviatedTaxHistoryWarning([{ DocumentType: 'PropertyRecordCard', ExtractionNotes: ABBREVIATED_NOTE }])).toBeNull();
  });

  it('warns when any one of several documents is an abbreviated tax history report', () => {
    expect(
      abbreviatedTaxHistoryWarning([
        { DocumentType: 'PropertyRecordCard', ExtractionNotes: null },
        { DocumentType: 'TaxHistoryReport', ExtractionNotes: ABBREVIATED_NOTE },
      ])
    ).toBe(ABBREVIATED_TAX_HISTORY_WARNING);
  });

  it('does not warn when there are no documents', () => {
    expect(abbreviatedTaxHistoryWarning([])).toBeNull();
  });
});

describe('taxHistoryDocumentIDs', () => {
  it('returns each distinct document id once, skipping rows without one', () => {
    const rows = [
      { TaxHistorySourceDocumentID: 'AAAAAAAA-0000-4000-8000-000000000001' },
      { TaxHistorySourceDocumentID: 'AAAAAAAA-0000-4000-8000-000000000001' },
      { TaxHistorySourceDocumentID: null },
      {},
      { TaxHistorySourceDocumentID: 'AAAAAAAA-0000-4000-8000-000000000002' },
    ];
    expect(taxHistoryDocumentIDs(rows)).toEqual(['AAAAAAAA-0000-4000-8000-000000000001', 'AAAAAAAA-0000-4000-8000-000000000002']);
  });

  it('returns nothing for no rows', () => {
    expect(taxHistoryDocumentIDs([])).toEqual([]);
  });
});
