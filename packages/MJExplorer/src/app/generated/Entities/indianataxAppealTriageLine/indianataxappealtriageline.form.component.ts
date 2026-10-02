import { Component } from '@angular/core';
import { indianataxAppealTriageLineEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'Appeal Triage Lines') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxappealtriageline-form',
    templateUrl: './indianataxappealtriageline.form.component.html'
})
export class indianataxAppealTriageLineFormComponent extends BaseFormComponent {
    public record!: indianataxAppealTriageLineEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'evidenceAssessment', sectionName: 'Evidence Assessment', isExpanded: true },
            { sectionKey: 'evidenceSource', sectionName: 'Evidence Source', isExpanded: true },
            { sectionKey: 'gradeModifiers', sectionName: 'Grade Modifiers', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false }
        ]);
    }
}

