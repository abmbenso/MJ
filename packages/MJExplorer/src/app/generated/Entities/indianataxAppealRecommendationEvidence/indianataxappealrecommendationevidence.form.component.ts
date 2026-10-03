import { Component } from '@angular/core';
import { indianataxAppealRecommendationEvidenceEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'Appeal Recommendation Evidences') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxappealrecommendationevidence-form',
    templateUrl: './indianataxappealrecommendationevidence.form.component.html'
})
export class indianataxAppealRecommendationEvidenceFormComponent extends BaseFormComponent {
    public record!: indianataxAppealRecommendationEvidenceEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'recommendationReference', sectionName: 'Recommendation Reference', isExpanded: true },
            { sectionKey: 'evidenceClassification', sectionName: 'Evidence Classification', isExpanded: true },
            { sectionKey: 'parcelInformation', sectionName: 'Parcel Information', isExpanded: true },
            { sectionKey: 'eventDetails', sectionName: 'Event Details', isExpanded: true },
            { sectionKey: 'valuationDetails', sectionName: 'Valuation Details', isExpanded: true },
            { sectionKey: 'sourceDocumentation', sectionName: 'Source Documentation', isExpanded: true },
            { sectionKey: 'boardDecisionDetails', sectionName: 'Board Decision Details', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false }
        ]);
    }
}

