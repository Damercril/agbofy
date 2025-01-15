import { Component } from '@angular/core';
import { FormBuilder } from '@angular/forms';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { NzUploadFile } from 'ng-zorro-antd/upload';
import { ICategory } from 'src/app/interfaces/icategory';
import { CategorieService } from 'src/app/services/categorie.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { DescriptionStepsComponent } from '../components/Steps/description-steps/description-steps.component';
import { NameStepsComponent } from '../components/Steps/name-steps/name-steps.component';
import { NgFor, NgIf } from '@angular/common';
import { SimpleBackNavigationComponent } from '../../../shared/simple-back-navigation/simple-back-navigation.component';

@Component({
    selector: 'app-edit-categorie',
    templateUrl: './edit-categorie.component.html',
    styleUrls: ['./edit-categorie.component.scss'],
    standalone: true,
    imports: [
        SimpleBackNavigationComponent,
        NgFor,
        NgIf,
        NameStepsComponent,
        DescriptionStepsComponent,
    ],
})
export class EditCategorieComponent {
  fileList: NzUploadFile[] = [];
  previewImage: string | undefined = '';
  previewVisible = false;
  selectedImage: File | any;
  isLoading: boolean = false;
  STEPS: Array<any> = [
    {
      key: 0,
      name: 'CATEGORY_NAME',
    },
    {
      key: 1,
      name: 'CATEGORY_DESCRIPTION',
    },
  ];

  categoryName = '';
  categoryDescription: string = '';
  currentStep: number = 1;
  categorie!: ICategory;
  constructor(
    private _fb: FormBuilder,
    private _notificationService: NzNotificationService,
    private _service: CategorieService,
    private _router: Router
  ) {
    this._service.categorie$.subscribe((response) => {
      this.categorie = response;
      this.categoryName = response.name.fr;
      this.categoryDescription = response.description.fr;
    });
  }

  goNextStep(event: any) {
    console.log(event);

    if (event.formKey === 0) {
      this.categoryName = event.formData.toString();
    }
    if (event.formKey === 1) {
      this.categoryDescription = event.formData.toString();

      this.onSubmit();

      return;
    }
    this.currentStep += 1;
  }

  goPrevious() {
    this.currentStep -= 1;
  }

  onSubmit() {
    this.isLoading = true;

    const dataSend = {
      name: this.categoryName,
      description: this.categoryDescription,
    };

    this._service.editOne(this.categorie.id, dataSend).subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS) {
          this._notificationService
            .success(
              'Opération éffectué',
              "L'édition de la catégorie a été éffectuée"
            )
            .onClose.subscribe(() => {
              this.isLoading = false;
              this._router.navigate([routeMap.category.list]);
            });
        } else {
          this.isLoading = false;

          this._notificationService.error(
            'Echec opération',
            "L'édition de la catégorie a échouée"
          );
        }
      },
      error: (error: any) => {
        this.isLoading = false;
        this._notificationService.error(
          'Echec opération',
          'La création de la catégorie a échouée'
        );
      },
    });
  }
}
