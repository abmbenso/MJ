import { Component } from '@angular/core';
import { indianataxvwAppealRecommendationListEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'Appeal Recommendation List') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxvwappealrecommendationlist-form',
    templateUrl: './indianataxvwappealrecommendationlist.form.component.html'
})
export class indianataxvwAppealRecommendationListFormComponent extends BaseFormComponent {
    public record!: indianataxvwAppealRecommendationListEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'recommendationIdentity', sectionName: 'Recommendation Identity', isExpanded: true },
            { sectionKey: 'subjectClassification', sectionName: 'Subject Classification', isExpanded: true },
            { sectionKey: 'subjectIdentification', sectionName: 'Subject Identification', isExpanded: true },
            { sectionKey: 'recommendationVerdict', sectionName: 'Recommendation Verdict', isExpanded: true },
            { sectionKey: 'recommendationMethodology', sectionName: 'Recommendation Methodology', isExpanded: true },
            { sectionKey: 'assessmentAndValuation', sectionName: 'Assessment and Valuation', isExpanded: true },
            { sectionKey: 'askAndSavingsAnalysis', sectionName: 'Ask and Savings Analysis', isExpanded: true },
            { sectionKey: 'appealGatesAndFlags', sectionName: 'Appeal Gates and Flags', isExpanded: true },
            { sectionKey: 'leadPropertyDetails', sectionName: 'Lead Property Details', isExpanded: true },
            { sectionKey: 'groupSummary', sectionName: 'Group Summary', isExpanded: true },
            { sectionKey: 'details', sectionName: 'Details', isExpanded: true },
            { sectionKey: 'triageAnalysis', sectionName: 'Triage Analysis', isExpanded: true },
            { sectionKey: 'notesAndDocumentation', sectionName: 'Notes and Documentation', isExpanded: true },
            { sectionKey: 'recommendationRanking', sectionName: 'Recommendation Ranking', isExpanded: true }
        ]);
    }
}

