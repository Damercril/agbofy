import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { NzModalService } from 'ng-zorro-antd/modal';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { MerchantShopService } from 'src/app/services/merchant-shop.service';
import { ModalService } from 'src/app/services/modal.service';
import { UtilsService } from 'src/app/services/utils.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { merchantRouteMap } from 'src/app/utils/merchantRouteMap';
import { routeMap } from 'src/app/utils/routeMap';
import { ShopItemComponent } from '../../../../shared/shop-item/shop-item.component';
import { AddButtonComponent } from '../add-button/add-button.component';
import { NgIf, NgFor } from '@angular/common';

@Component({
  selector: 'app-grid-ui',
  templateUrl: './grid-ui.component.html',
  styleUrls: ['./grid-ui.component.scss'],
  standalone: true,
  imports: [NgIf, AddButtonComponent, NgFor, ShopItemComponent],
})
export class GridUIComponent {
  total: number = 0;
  listOfData: Array<any> = [];
  isLoading: boolean = false;

  fetchingText = 'Nous récupérons vos différentes boutiques';

  constructor(
    private _modal: NzModalService,
    private _modalService: ModalService,
    private _notificationService: NzNotificationService,
    private _service: MerchantShopService,
    private _router: Router,
    private _utilService: UtilsService
  ) {
    this.getAllShops();
  }

  getAllShops() {
    this.isLoading = true;
    return this._service.getShopList().subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000) {
          this.listOfData = response.data;
          this.total = response.data.length;
          this.isLoading = false;
        } else {
          this.isLoading = false;
          this._notificationService.error('Erreur', response.statusMessage);
        }
      },

      error: (error: any) => {
        this.isLoading = false;
        this._notificationService.error(
          'Erreur',
          'Une erreur est survenue lors de la récupération de vos boutiques. Veuillez réessayez plus tard.'
        );
      },
    });
  }

  onActiveShop(event: any) {
    const id = event.id;
    this.handleShopActivation(id);
    // this._modalService.openConfirmActive().subscribe((result) => {
    //   if (result.confirmed) {

    //   }
    // });
  }

  handleShopActivation(id: string) {
    this.fetchingText = 'Connexion a la boutique';
    this.isLoading = true;
    this._service.activeOneShop(id, {}).subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS) {
          this._utilService.SetToken(response.data);
          this._router.navigate([routeMap.dashboard]);
          this.isLoading = false;
        } else {
          this._notificationService.error('Erreur', response.statusMessage);
        }
      },
      error: (error) => {
        this._notificationService.error(
          'Erreur',
          'une erreur est survenue la sélection du compe de cette boutique'
        );
      },
    });
  }

  goCreateShop() {
    this._router.navigate([merchantRouteMap.shops.create]);
  }
}
