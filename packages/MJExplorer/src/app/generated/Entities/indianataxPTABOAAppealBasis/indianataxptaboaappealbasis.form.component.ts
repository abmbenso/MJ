import { Component } from '@angular/core';
import { indianataxPTABOAAppealBasisEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'PTABOA Appeal Basis') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxptaboaappealbasis-form',
    templateUrl: './indianataxptaboaappealbasis.form.component.html'
})
export class indianataxPTABOAAppealBasisFormComponent extends BaseFormComponent {
    public record!: indianataxPTABOAAppealBasisEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'appealReference', sectionName: 'Appeal Reference', isExpanded: true },
            { sectionKey: 'appealBasisDetails', sectionName: 'Appeal Basis Details', isExpanded: true },
            { sectionKey: 'classificationInformation', sectionName: 'Classification Information', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false }
        ]);
    }
}

