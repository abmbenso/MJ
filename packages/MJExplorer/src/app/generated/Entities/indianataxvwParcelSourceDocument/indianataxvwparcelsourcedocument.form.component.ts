import { Component } from '@angular/core';
import { indianataxvwParcelSourceDocumentEntity } from 'mj_generatedentities';
import { RegisterClass } from '@memberjunction/global';
import { BaseFormComponent } from '@memberjunction/ng-base-forms';

@RegisterClass(BaseFormComponent, 'Parcel Source Documents') // Tell MemberJunction about this class
@Component({
    standalone: false,
    selector: 'gen-indianataxvwparcelsourcedocument-form',
    templateUrl: './indianataxvwparcelsourcedocument.form.component.html'
})
export class indianataxvwParcelSourceDocumentFormComponent extends BaseFormComponent {
    public record!: indianataxvwParcelSourceDocumentEntity;

    override async ngOnInit() {
        await super.ngOnInit();
        this.initSections([
            { sectionKey: 'identification', sectionName: 'Identification', isExpanded: true },
            { sectionKey: 'parcelReference', sectionName: 'Parcel Reference', isExpanded: true },
            { sectionKey: 'documentReference', sectionName: 'Document Reference', isExpanded: true },
            { sectionKey: 'documentDetails', sectionName: 'Document Details', isExpanded: true },
            { sectionKey: 'documentSource', sectionName: 'Document Source', isExpanded: true }
        ]);
    }
}

