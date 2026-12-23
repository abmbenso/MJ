import { describe, it, expect, vi } from 'vitest';

/**
 * The detail panel's record-card control. Angular is mocked so the class is exercised without the runtime
 * (same pattern as property-search-grid.test.ts). Rows are invented.
 */
vi.mock('@angular/core', () => ({
  Component: () => (target: Function) => target,
  Input: () => () => {},
  Output: () => () => {},
  ViewChild: () => () => {},
  EventEmitter: class {
    emit() {}
  },
  ElementRef: class {},
  ChangeDetectionStrategy: { OnPush: 1 },
}));

import { PropertyDetailPanelComponent } from '../PropertySearch/property-detail-panel.component';
import type { MergedParcelRow } from '../PropertySearch/property-search-agent-context';

const held = { ParcelID: 'p-1', VerifyURL: 'https://maps.indy.gov/AssessorPropertyCards.Reports.Service/ReportPage.aspx?ParcelNumber=1234567', VerifyHeldGis: '1234567' } as MergedParcelRow;
const county = { ParcelID: 'p-2', VerifyURL: 'https://acimap.us/website/prc/021617100003000048.pdf', VerifyHeldGis: null } as MergedParcelRow;

describe('detail panel record card', () => {
  it('names the held-copy key of the parcel on screen', () => {
    const panel = new PropertyDetailPanelComponent();
    panel.Parcel = held;
    expect(panel.HeldCardGis).toBe('1234567');
  });

  it('has no held-copy key for a county link, or with no parcel', () => {
    const panel = new PropertyDetailPanelComponent();
    expect(panel.HeldCardGis).toBeNull();
    panel.Parcel = county;
    expect(panel.HeldCardGis).toBeNull();
    expect(panel.VerifyURL).toBe(county.VerifyURL);
  });

  it('asks the host for the card of the parcel on screen', () => {
    const panel = new PropertyDetailPanelComponent();
    panel.Parcel = held;
    const emit = vi.spyOn(panel.CardRequested, 'emit');
    panel.RequestCard();
    expect(emit).toHaveBeenCalledWith(held);
  });

  it('asks for nothing when the parcel has no held-copy key', () => {
    const panel = new PropertyDetailPanelComponent();
    panel.Parcel = county;
    const emit = vi.spyOn(panel.CardRequested, 'emit');
    panel.RequestCard();
    expect(emit).not.toHaveBeenCalled();
  });
});
