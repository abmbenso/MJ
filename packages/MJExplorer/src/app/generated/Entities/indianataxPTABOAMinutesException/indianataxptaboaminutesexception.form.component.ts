import { Component } from '@angular/core';
import { indianataxPTABOAMinutesExceptionEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'PTABOA Minutes Exceptions') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxptaboaminutesexception-form',
    templateUrl: './indianataxptaboaminutesexception.form.component.html'
})
export class indianataxPTABOAMinutesExceptionFormComponent extends BaseFormComponent {
    public record!: indianataxPTABOAMinutesExceptionEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'documentReference', sectionName: 'Document Reference', isExpanded: true },
            { sectionKey: 'exceptionPosition', sectionName: 'Exception Position', isExpanded: true },
            { sectionKey: 'exceptionDetails', sectionName: 'Exception Details', isExpanded: true },
            { sectionKey: 'exceptionTarget', sectionName: 'Exception Target', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false }
        ]);
    }
}

