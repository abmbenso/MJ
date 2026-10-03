import { Component } from '@angular/core';
import { indianataxAppealFilingEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'Appeal Filings') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxappealfiling-form',
    templateUrl: './indianataxappealfiling.form.component.html'
})
export class indianataxAppealFilingFormComponent extends BaseFormComponent {
    public record!: indianataxAppealFilingEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'appealFilingDetails', sectionName: 'Appeal Filing Details', isExpanded: true },
            { sectionKey: 'propertyIdentification', sectionName: 'Property Identification', isExpanded: true },
            { sectionKey: 'appealClassification', sectionName: 'Appeal Classification', isExpanded: true },
            { sectionKey: 'valuationDetails', sectionName: 'Valuation Details', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false }
        ]);
    }
}

