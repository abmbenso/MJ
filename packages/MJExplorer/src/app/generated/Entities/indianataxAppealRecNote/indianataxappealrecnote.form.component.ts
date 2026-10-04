import { Component } from '@angular/core';
import { indianataxAppealRecNoteEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'Appeal Rec Notes') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxappealrecnote-form',
    templateUrl: './indianataxappealrecnote.form.component.html'
})
export class indianataxAppealRecNoteFormComponent extends BaseFormComponent {
    public record!: indianataxAppealRecNoteEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'appealSubject', sectionName: 'Appeal Subject', isExpanded: true },
            { sectionKey: 'recommendationNote', sectionName: 'Recommendation Note', isExpanded: true },
            { sectionKey: 'noteGeneration', sectionName: 'Note Generation', isExpanded: true },
            { sectionKey: 'recommendationReference', sectionName: 'Recommendation Reference', isExpanded: true },
            { sectionKey: 'editHistory', sectionName: 'Edit History', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false }
        ]);
    }
}

