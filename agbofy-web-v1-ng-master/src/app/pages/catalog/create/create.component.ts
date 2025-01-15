import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { NzMessageService } from 'ng-zorro-antd/message';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { NzUploadFile } from 'ng-zorro-antd/upload';
import { Observable, Observer } from 'rxjs';
import { CatalogService } from 'src/app/services/catalog.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { ProductImageStepsComponent } from './components/Steps/product-image-steps/product-image-steps.component';
import { PriceStockStepsComponent } from './components/Steps/price-stock-steps/price-stock-steps.component';
import { ProductTitleStepsComponent } from './components/Steps/product-title-steps/product-title-steps.component';
import { NgFor, NgIf } from '@angular/common';

@Component({
    selector: 'app-create',
    templateUrl: './create.component.html',
    styleUrls: ['./create.component.scss'],
    standalone: true,
    imports: [
        NgFor,
        NgIf,
        ProductTitleStepsComponent,
        PriceStockStepsComponent,
        ProductImageStepsComponent,
    ],
})
export class CreateComponent {
  STEPS: Array<any> = [
    {
      key: 0,
      name: 'PRODUCT_NAME',
    },

    {
      key: 1,
      name: 'PRODUCT_PRICE_STOCK',
    },
    {
      key: 2,
      name: 'PRODUCT_PICTURE',
    },
  ];

  productPrice: number = 0;
  productName = '';
  productDescription: string = '';
  productCategorie: string = '';
  currentStep: number = 1;
  productQuantity: number = 0;
  productsImages: NzUploadFile[] = [];
  isLoading: boolean = false;

  constructor(
    private _notificationService: NzNotificationService,
    private _router: Router,
    private _service: CatalogService
  ) {}

  goNextStep(event: any) {
    if (event.formKey === 0) {
      this.productName = event.formData.name;
      this.productDescription = event.formData.description;
      this.productCategorie = event.formData.categorie;
    }
    if (event.formKey === 1) {
      this.productPrice = event.formData.price;
      this.productQuantity = event.formData.quantity;
    }
    if (event.formKey === 2) {
      //Gerer l'image du produit

      this.productsImages = event.productImages;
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
    formData.append('name', this.productName);
    formData.append('category', this.productCategorie.toString());

    if (this.productName) {
      formData.append('description', this.productName);
    }
    if (this.productPrice) {
      formData.append('price', this.productPrice.toString());
    }
    if (this.productQuantity) {
      formData.append('quantity', this.productQuantity.toString());
    }

    this.productsImages.forEach((file) => {
      let identity = file.originFileObj;
      formData.append('images', identity as File);
    });

    this._service.create(formData).subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS) {
          this.isLoading = false;
          this._router.navigate([routeMap.catalog.list]).then(() => {
            this._notificationService.success(
              'Opération éffectué',
              'Le catalogue a été enregistrer'
            );
          });
        } else {
          this.isLoading = false;

          this._notificationService.error(
            'Echec opération',
            'La création du catalogue a échouée'
          );
        }
      },
      error: (error: any) => {
        this.isLoading = false;
        this._notificationService.error(
          'Echec opération',
          'La création du catalogue a échouée'
        );
      },
    });
  }
}
