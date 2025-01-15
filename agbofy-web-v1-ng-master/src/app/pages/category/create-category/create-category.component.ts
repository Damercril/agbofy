import { Component } from '@angular/core';
import {
  FormBuilder,
  FormControl,
  FormGroup,
  Validators,
} from '@angular/forms';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { NzUploadChangeParam, NzUploadFile } from 'ng-zorro-antd/upload';
import { CategorieService } from 'src/app/services/categorie.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { AddImgStepsComponent } from '../components/Steps/add-img-steps/add-img-steps.component';
import { DescriptionStepsComponent } from '../components/Steps/description-steps/description-steps.component';
import { NameStepsComponent } from '../components/Steps/name-steps/name-steps.component';
import { NgFor, NgIf } from '@angular/common';
import { SimpleBackNavigationComponent } from '../../../shared/simple-back-navigation/simple-back-navigation.component';

@Component({
    selector: 'app-create-category',
    templateUrl: './create-category.component.html',
    styleUrls: ['./create-category.component.scss'],
    standalone: true,
    imports: [
        SimpleBackNavigationComponent,
        NgFor,
        NgIf,
        NameStepsComponent,
        DescriptionStepsComponent,
        AddImgStepsComponent,
    ],
})
export class CreateCategoryComponent {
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
    {
      key: 2,
      name: 'PRODUCT_PICTURE',
    },
  ];

  productPrice: number = 0;
  categoryName = '';
  categoryDescription: string = '';
  currentStep: number = 1;

  constructor(
    private _fb: FormBuilder,
    private _notificationService: NzNotificationService,
    private _service: CategorieService,
    private _router: Router
  ) {}

  goNextStep(event: any) {
    console.log(event);

    if (event.formKey === 0) {
      this.categoryName = event.formData.toString();
    }
    if (event.formKey === 1) {
      this.categoryDescription = event.formData.toString();
    }
    if (event.formKey === 2) {
      //Gerer l'image du produit
      this.selectedImage = event.formData;
      this.onSubmit();

      return;
    }
    this.currentStep += 1;
  }

  goPrevious() {
    this.currentStep -= 1;
  }

  onSubmit() {
    const formData = new FormData();
    this.isLoading = true;
    if (this.selectedImage) {
      formData.append('image', this.selectedImage);
    }

    formData.append('name', this.categoryName);
    if (this.categoryDescription) {
      formData.append('description', this.categoryDescription);
    }

    this._service.create(formData).subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS) {
          this._router.navigate([routeMap.category.list]).then(() => {
            this._notificationService.success(
              'Opération éffectué',
              'La création de la catégorie a été éffectuée'
            );
          });
        } else {
          this.isLoading = false;

          this._notificationService.error(
            'Echec opération',
            'La création de la catégorie a échouée'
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
