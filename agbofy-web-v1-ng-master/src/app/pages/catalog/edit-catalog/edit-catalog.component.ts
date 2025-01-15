import { Component } from '@angular/core';
import { FormGroup, FormBuilder, FormControl, Validators, FormsModule, ReactiveFormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { ICatalog } from 'src/app/interfaces/icatalog';
import { ICategory } from 'src/app/interfaces/icategory';
import { CatalogService } from 'src/app/services/catalog.service';
import { CategorieService } from 'src/app/services/categorie.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { numericValidator } from 'src/app/utils/validators';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NgFor } from '@angular/common';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzGridModule } from 'ng-zorro-antd/grid';

@Component({
    selector: 'app-edit-catalog',
    templateUrl: './edit-catalog.component.html',
    styleUrls: ['./edit-catalog.component.scss'],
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
    ],
})
export class EditCatalogComponent {
  form!: FormGroup;
  categories: ICategory[] = [];
  catalog!: ICatalog;
  isLoading: boolean = false;

  constructor(
    private _fb: FormBuilder,
    private _categorieService: CategorieService,
    private _service: CatalogService,
    private _notificationService: NzNotificationService,
    private _router: Router
  ) {
    this.getCategories();
    this._service.catalog$.subscribe((response) => {
      this.catalog = response;
    });

    this.form = this._fb.group({
      name: new FormControl(this.catalog.name.fr, [Validators.required]),
      price: new FormControl(this.catalog.price, [
        Validators.required,
        numericValidator(),
      ]),
      category: new FormControl(this.catalog.mainCategory.id, [
        Validators.required,
      ]),
      description: new FormControl(this.catalog.description.fr, []),
    });
  }

  ngOnInit(): void {}

  getCategories() {
    this._categorieService.getAll().subscribe((response) => {
      this.categories = response.data.items;
    });
  }

  onSubmit() {
    this.isLoading = true;
    const dataSend = { ...this.form.getRawValue() };

    this._service.editOne(this.catalog.id, dataSend).subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS) {
          this.isLoading = false;
          this._router.navigate([routeMap.catalog.list]).then(() => {
            this._notificationService.success(
              'Opération éffectué',
              'Le catalogue a été mis à jour'
            );
          });
        } else {
          this.isLoading = false;

          this._notificationService.error(
            'Echec opération',
            "L'édition du catalogue a échouée"
          );
        }
      },
      error: (error: any) => {
        this.isLoading = false;
        this._notificationService.error(
          'Echec opération',
          "L'édition du catalogue a échouée"
        );
      },
    });
  }
}
