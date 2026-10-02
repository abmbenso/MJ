import { Component } from '@angular/core';
import { indianataxAppealTriageEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';
import {  } from "@memberjunction/ng-entity-viewer"

@RegisterClass(BaseFormComponent, 'Appeal Triages') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxappealtriage-form',
    templateUrl: './indianataxappealtriage.form.component.html'
})
export class indianataxAppealTriageFormComponent extends BaseFormComponent {
    public record!: indianataxAppealTriageEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'appealAssessment', sectionName: 'Appeal Assessment', isExpanded: true },
            { sectionKey: 'strengthAnalysis', sectionName: 'Strength Analysis', isExpanded: true },
            { sectionKey: 'successLikelihood', sectionName: 'Success Likelihood', isExpanded: true },
            { sectionKey: 'financialImpact', sectionName: 'Financial Impact', isExpanded: true },
            { sectionKey: 'expectedSavings', sectionName: 'Expected Savings', isExpanded: true },
            { sectionKey: 'triageRanking', sectionName: 'Triage Ranking', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false },
            { sectionKey: 'appealTriageLines', sectionName: 'Appeal Triage Lines', isExpanded: false }
        ]);
    }
}

