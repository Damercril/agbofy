import { Component, EventEmitter, Input, OnInit, Output } from '@angular/core';
import { FormBuilder, FormControl, FormGroup, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { ICategory } from 'src/app/interfaces/icategory';
import { IDropdown } from 'src/app/interfaces/idropdown';
import { CategorieService } from 'src/app/services/categorie.service';
import { ShortCategorieFormModalComponent } from '../../short-categorie-form-modal/short-categorie-form-modal.component';
import { NzModalService } from 'ng-zorro-antd/modal';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NgFor } from '@angular/common';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';

@Component({
    selector: 'app-product-title-steps',
    templateUrl: './product-title-steps.component.html',
    styleUrls: ['./product-title-steps.component.scss'],
    standalone: true,
    imports: [
        FormsModule,
        ReactiveFormsModule,
        NzGridModule,
        NzFormModule,
        NzButtonModule,
        NzInputModule,
        NzSelectModule,
        NgFor,
        NzWaveModule,
        NzIconModule,
    ],
})
export class ProductTitleStepsComponent implements OnInit {
  @Output('onGoNext') onGoNext = new EventEmitter<any>();
  @Input('name') name: string = '';
  @Input('categorie') categorie: string | null = null;
  @Input('description') description: string = '';
  form!: FormGroup;
  categories: ICategory[] = [];

  constructor(
    private _fb: FormBuilder,
    private _categorieService: CategorieService,
    private _modalService: NzModalService
  ) {
    this.getCategories();
  }

  ngOnInit(): void {
    this.form = this._fb.group({
      name: new FormControl(this.name, [Validators.required]),
      categorie: new FormControl(this.categorie, [Validators.required]),
      description: new FormControl(this.description, []),
    });
  }

  getCategories() {
    this._categorieService.getAll().subscribe((response) => {
      this.categories = response.data.items;
    });
  }

  addNewCategory() {
    const modalRef = this._modalService
      .create<ShortCategorieFormModalComponent, any>({
        nzContent: ShortCategorieFormModalComponent,
        nzWidth: 500,
        nzFooter: null,
        nzMaskClosable: false,
        nzTitle: 'Ajouter une nouvelle catégorie',
        nzClosable: true,
        nzClassName: 'no-radius',
        nzBodyStyle: { padding: '0px' },
        nzData: {},
      })
      .afterClose.subscribe((response) => {
        if (response.continue) {
          this.getCategories();
        }
      });
  }

  goNextStep() {
    this.onGoNext.emit({
      formData: this.form.getRawValue(),
      formKey: 0,
    });
  }
}
