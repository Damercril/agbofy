import { Component } from '@angular/core';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { MerchantShopService } from 'src/app/services/merchant-shop.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NgFor, NgIf, NgStyle } from '@angular/common';
import { NzTableModule } from 'ng-zorro-antd/table';

@Component({
    selector: 'app-table-ui',
    templateUrl: './table-ui.component.html',
    styleUrls: ['./table-ui.component.scss'],
    standalone: true,
    imports: [
        NzTableModule,
        NgFor,
        NgIf,
        NgStyle,
        NzButtonModule,
        NzIconModule,
    ],
})
export class TableUIComponent {
  pictureUrl: string = 'https://ui-avatars.com/api/?name=';

  colums = [
    {
      label: 'Image',
      width: '80px',
      key: '',
    },
    {
      label: 'Libelle',
      width: null,
      key: '',
    },
  ];
  isLoading: boolean = false;
  total: number = 0;
  listOfData: Array<any> = [];

  constructor(
    private _service: MerchantShopService,
    private _notificationService: NzNotificationService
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
}
