import { Component } from '@angular/core';
import { indianataxPTABOAForm115Entity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';
import {  } from "@memberjunction/ng-entity-viewer"

@RegisterClass(BaseFormComponent, 'PTABOA Form 115s') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxptaboaform115-form',
    templateUrl: './indianataxptaboaform115.form.component.html'
})
export class indianataxPTABOAForm115FormComponent extends BaseFormComponent {
    public record!: indianataxPTABOAForm115Entity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'batchInformation', sectionName: 'Batch Information', isExpanded: true },
            { sectionKey: 'appealIdentification', sectionName: 'Appeal Identification', isExpanded: true },
            { sectionKey: 'assessedValues', sectionName: 'Assessed Values', isExpanded: true },
            { sectionKey: 'propertyOwnerInformation', sectionName: 'Property Owner Information', isExpanded: true },
            { sectionKey: 'boardAction', sectionName: 'Board Action', isExpanded: true },
            { sectionKey: 'systemMetadata', sectionName: 'System Metadata', isExpanded: false },
            { sectionKey: 'pTABOAAppeals', sectionName: 'PTABOA Appeals', isExpanded: false },
            { sectionKey: 'appealOutcomes', sectionName: 'Appeal Outcomes', isExpanded: false }
        ]);
    }
}

