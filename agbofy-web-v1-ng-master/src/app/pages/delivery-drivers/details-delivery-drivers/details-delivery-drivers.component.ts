import { Component, ElementRef, Renderer2 } from '@angular/core';
import { FormBuilder } from '@angular/forms';
import { Router } from '@angular/router';
import { NzModalService } from 'ng-zorro-antd/modal';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { IDeliveryMan } from 'src/app/interfaces/idelivery-man';
import { DeliveryManService } from 'src/app/services/delivery-man.service';
import { ModalService } from 'src/app/services/modal.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { GenderPipe } from '../../../pipes/gender.pipe';
import { NzTableModule } from 'ng-zorro-antd/table';
import { FileUploadButtonComponent } from '../../../shared/file-upload-button/file-upload-button.component';
import { NgIf, NgStyle, NgFor } from '@angular/common';
import { SimpleBackNavigationComponent } from '../../../shared/simple-back-navigation/simple-back-navigation.component';
import { routeMap } from 'src/app/utils/routeMap';
import { DeliveryManOrdersFilterComponent } from '../components/delivery-man-orders-filter/delivery-man-orders-filter.component';
import { NzGridModule } from 'ng-zorro-antd/grid';

@Component({
  selector: 'app-details-delivery-drivers',
  templateUrl: './details-delivery-drivers.component.html',
  styleUrls: ['./details-delivery-drivers.component.scss'],
  standalone: true,
  imports: [
    DeliveryManOrdersFilterComponent,
    SimpleBackNavigationComponent,
    NgIf,
    NgStyle,
    FileUploadButtonComponent,
    NzTableModule,
    NgFor,
    GenderPipe,
    NzGridModule,
  ],
})
export class DetailsDeliveryDriversComponent {
  dataSet = [];

  pictureUrl: string | any =
    'https://ui-avatars.com/api/?background=ff7c41&color=fff&bold=true&name=';
  isLoading: boolean = false;
  deliveryMan!: IDeliveryMan;
  totalDeliveryProgress: number = 0;
  totalDeliveryDelivered: number = 0;

  constructor(
    private _fb: FormBuilder,
    private _notificationService: NzNotificationService,
    private _modalService: ModalService,
    private _service: DeliveryManService,
    private _router: Router,
    private renderer: Renderer2,
    private el: ElementRef,
    private _modal: ModalService
  ) {
    this._service.deliveryMan$.subscribe((response) => {
      this.deliveryMan = response;

      if (this.deliveryMan.avatar) {
        this.pictureUrl = this.deliveryMan.avatar;
      } else {
        this.pictureUrl =
          this.pictureUrl + this.deliveryMan.lastName.slice(0, 2);
      }
    });

    this._service
      .getOrdersShipmentStatus(this.deliveryMan.id)
      .subscribe((response) => {
        console.log(response);
        if (
          response.statusCode === API_RESPONSE_STATUS.SUCCESS ||
          response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000
        ) {
          this.totalDeliveryDelivered = response.data.totalDeliveriesInProgress;
          this.totalDeliveryDelivered = response.data.totalDeliveredOrders;
        }
      });
  }

  onDelete() {
    this._modal.openDeleteModal().subscribe((result) => {
      if (result.confirmed) {
        this.deleteData();
      }
    });
  }

  deleteData() {
    this.isLoading = true;
    this._service.deleteOne(this.deliveryMan.id).subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS) {
          this.isLoading = false;
          this._router.navigate([routeMap.delivery.list]).then(() => {
            this._notificationService.success(
              'Opération terminé',
              'Le compte du livreur a été supprimé !'
            );
          });
        } else {
          this.isLoading = false;

          this._notificationService.error('Erreur', response.statusMessage);
        }
      },
      error: (error) => {
        this._notificationService.error(
          'Erreur',
          'une erreur est survenue lors de la suppression'
        );
      },
    });
  }

  onFileSelected(file: File) {
    const allowedTypes = ['image/jpeg', 'image/png', 'image/jpg'];
    // Return if the file is not allowed
    if (!allowedTypes.includes(file.type)) {
      const message =
        'Image non valide. Les extensions autorisées sont jpeg,png et le jpg';
      this._notificationService.error('Attentiton', message);
      return;
    }

    const formData = new FormData();
    formData.append('image', file);
    this.isLoading = true;
    this._service
      .uploadIllustrator(formData, this.deliveryMan.id)
      .subscribe((response) => {
        if (
          response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 ||
          response.statusCode === API_RESPONSE_STATUS.SUCCESS
        ) {
          this.isLoading = false;

          this.displaySuccessModal();

          // this._notificationService
          //   .success('Information', response.statusMessage)
          //   .onClose.subscribe(() => {
          //     window.location.reload();
          //   });
        } else {
          this.isLoading = false;

          const message =
            response.statusMessage ||
            "Une erreur est survenue lors de la modification de l'image. Veuillez réessayer plus tard.";

          this._notificationService.error('Erreur', message);
        }
      });
  }

  displaySuccessModal() {
    this._modalService
      .successShopCreation(
        'Félicitation',
        'La photo de profil du livreur a été modifié. Cliquez pour recharger la page'
      )
      .subscribe((response) => {
        if (response.continue) {
          window.location.reload();
        }
      });
  }
}
