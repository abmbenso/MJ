import { Component } from '@angular/core';
import { indianataxAppealRecommendationNoteEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'Appeal Recommendation Notes') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxappealrecommendationnote-form',
    templateUrl: './indianataxappealrecommendationnote.form.component.html'
})
export class indianataxAppealRecommendationNoteFormComponent extends BaseFormComponent {
    public record!: indianataxAppealRecommendationNoteEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'appealSubject', sectionName: 'Appeal Subject', isExpanded: true },
            { sectionKey: 'appealDetails', sectionName: 'Appeal Details', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false }
        ]);
    }
}

