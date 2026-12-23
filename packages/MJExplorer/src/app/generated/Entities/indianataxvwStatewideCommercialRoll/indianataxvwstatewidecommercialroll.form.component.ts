import { Component } from '@angular/core';
import { indianataxvwStatewideCommercialRollEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'Statewide Commercial Roll') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxvwstatewidecommercialroll-form',
    templateUrl: './indianataxvwstatewidecommercialroll.form.component.html'
})
export class indianataxvwStatewideCommercialRollFormComponent extends BaseFormComponent {
    public record!: indianataxvwStatewideCommercialRollEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'parcelIdentification', sectionName: 'Parcel Identification', isExpanded: true },
            { sectionKey: 'propertyLocation', sectionName: 'Property Location', isExpanded: true },
            { sectionKey: 'taxpayerInformation', sectionName: 'Taxpayer Information', isExpanded: true },
            { sectionKey: 'propertyClassification', sectionName: 'Property Classification', isExpanded: true },
            { sectionKey: 'assessmentValues', sectionName: 'Assessment Values', isExpanded: true },
            { sectionKey: 'propertyCharacteristics', sectionName: 'Property Characteristics', isExpanded: true },
            { sectionKey: 'dLGFAssessmentValues', sectionName: 'DLGF Assessment Values', isExpanded: true },
            { sectionKey: 'headlineAssessmentValues', sectionName: 'Headline Assessment Values', isExpanded: true },
            { sectionKey: 'taxInformation', sectionName: 'Tax Information', isExpanded: true },
            { sectionKey: 'ownerInformation', sectionName: 'Owner Information', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false }
        ]);
    }
}

