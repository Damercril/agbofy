import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { IArticleCart, IOrder } from 'src/app/interfaces/iorder';
import { ModalService } from 'src/app/services/modal.service';
import { OrderService } from 'src/app/services/order.service';
import { API_RESPONSE_STATUS, ORDER_STATUS } from 'src/app/utils/enum';
import { OrderStatusPipe } from '../../../pipes/order-status.pipe';
import { NzTagModule } from 'ng-zorro-antd/tag';
import { OrderArticleItemComponent } from '../components/UI/order-article-item/order-article-item.component';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NgIf, NgFor, CurrencyPipe } from '@angular/common';
import { SimpleBackNavigationComponent } from '../../../shared/simple-back-navigation/simple-back-navigation.component';

@Component({
  selector: 'app-order-details',
  templateUrl: './order-details.component.html',
  styleUrls: ['./order-details.component.scss'],
  standalone: true,
  imports: [
    SimpleBackNavigationComponent,
    NgIf,
    NzButtonModule,
    NzWaveModule,
    NzGridModule,
    NgFor,
    OrderArticleItemComponent,
    NzTagModule,
    CurrencyPipe,
    OrderStatusPipe,
  ],
})
export class OrderDetailsComponent {
  order!: IOrder;
  constructor(
    private _router: Router,
    private modalService: ModalService,
    private _service: OrderService,
    private notificationService: NzNotificationService
  ) {
    this._service.order$.subscribe((response) => {
      this.order = response;
    });
  }

  onChangeStatus() {
    this.modalService.changeOrderStatus().subscribe((response) => {
      if (response && response.confirmed) {
        const formData = response.formData;

        const dataSend = {
          status: formData.status,
          deliveryFee: 0,
          reason: formData.status === 'ACCEPTED' ? null : formData.reason,
          deliveryDate:
            formData.status === 'ACCEPTED' ? formData.deliveryDate : null,
        };

        this._service.changeStatus(dataSend, this.order.id).subscribe({
          next: (response: any) => {
            if (
              response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 ||
              response.statusCode === API_RESPONSE_STATUS.SUCCESS
            ) {
              this.modalService
                .successShopCreation(
                  'Opération terminée',
                  'Le statut de la commande a changé'
                )
                .subscribe((res) => {
                  if (res.continue) {
                    window.location.reload();
                  }
                });
            } else {
              this.notificationService.error(
                'Erreur',
                'Une erreur est survenue lors de la modification du statu de votre commande'
              );
            }
          },
        });
      }
    });
  }
  onSelectDeliveryMan() {
    this.modalService.selectDeliveryMan().subscribe((response) => {
      if (response && response.confirmed) {
        this._service
          .assignToDeliveryMan(response.formData, this.order.id)
          .subscribe({
            next: (response: any) => {
              if (
                response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 ||
                response.statusCode === API_RESPONSE_STATUS.SUCCESS
              ) {
                this.modalService
                  .successShopCreation(
                    'Opération terminée',
                    'La commande a été assignée au livreur !'
                  )
                  .subscribe((res) => {
                    if (res.continue) {
                      window.location.reload();
                    }
                  });
              } else {
                this.notificationService.error(
                  'Erreur',
                  "Une erreur est survenue lors de l'assignation de votre commande au livreur"
                );
              }
            },
          });
      }
    });
  }

  showAssignBtn() {
    return this.order.status === ORDER_STATUS.ACCEPTED;
  }
  orderTotal(): number {
    if (
      !this.order ||
      !this.order.articlesCartList ||
      !Array.isArray(this.order.articlesCartList)
    ) {
      return 0;
    }

    let total = 0;

    for (const article of this.order.articlesCartList) {
      if (
        article &&
        typeof article === 'object' &&
        'price' in article &&
        'quantity' in article
      ) {
        const articlePrice = article.price;
        const articleQuantity = article.quantity;

        if (
          typeof articlePrice === 'number' &&
          typeof articleQuantity === 'number'
        ) {
          total += articlePrice * articleQuantity;
        }
      }
    }

    return total;
  }
}
