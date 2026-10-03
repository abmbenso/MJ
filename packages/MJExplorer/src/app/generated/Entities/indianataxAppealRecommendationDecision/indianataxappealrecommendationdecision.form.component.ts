import { Component } from '@angular/core';
import { indianataxAppealRecommendationDecisionEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'Appeal Recommendation Decisions') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxappealrecommendationdecision-form',
    templateUrl: './indianataxappealrecommendationdecision.form.component.html'
})
export class indianataxAppealRecommendationDecisionFormComponent extends BaseFormComponent {
    public record!: indianataxAppealRecommendationDecisionEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'appealSubject', sectionName: 'Appeal Subject', isExpanded: true },
            { sectionKey: 'recommendationDecision', sectionName: 'Recommendation Decision', isExpanded: true },
            { sectionKey: 'ruleContext', sectionName: 'Rule Context', isExpanded: true },
            { sectionKey: 'decisionAudit', sectionName: 'Decision Audit', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false }
        ]);
    }
}

