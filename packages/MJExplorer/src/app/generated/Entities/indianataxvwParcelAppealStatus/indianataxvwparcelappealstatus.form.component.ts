import { Component } from '@angular/core';
import { indianataxvwParcelAppealStatusEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'Parcel Appeal Statuses') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxvwparcelappealstatus-form',
    templateUrl: './indianataxvwparcelappealstatus.form.component.html'
})
export class indianataxvwParcelAppealStatusFormComponent extends BaseFormComponent {
    public record!: indianataxvwParcelAppealStatusEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'identification', sectionName: 'Identification', isExpanded: true },
            { sectionKey: 'appealReference', sectionName: 'Appeal Reference', isExpanded: true },
            { sectionKey: 'parcelIdentification', sectionName: 'Parcel Identification', isExpanded: true },
            { sectionKey: 'appealStatus', sectionName: 'Appeal Status', isExpanded: true },
            { sectionKey: 'valuationDetails', sectionName: 'Valuation Details', isExpanded: true },
            { sectionKey: 'appealTimeline', sectionName: 'Appeal Timeline', isExpanded: true },
            { sectionKey: 'dataQuality', sectionName: 'Data Quality', isExpanded: true },
            { sectionKey: 'appealDetails', sectionName: 'Appeal Details', isExpanded: true },
            { sectionKey: 'documentReference', sectionName: 'Document Reference', isExpanded: true },
            { sectionKey: 'details', sectionName: 'Details', isExpanded: true }
        ]);
    }
}

