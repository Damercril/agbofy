import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { NzButtonSize } from 'ng-zorro-antd/button';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { Subscription } from 'rxjs';
import { Pagination } from 'src/app/abstracts/Pagination';
import { DeliveryManService } from 'src/app/services/delivery-man.service';
import { ModalService } from 'src/app/services/modal.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { GridUIComponent } from '../components/UI/grid-ui/grid-ui.component';
import { TableUIComponent } from '../components/UI/table-ui/table-ui.component';
import { NgIf } from '@angular/common';
import { SimpleTopNavigationComponent } from '../../../shared/simple-top-navigation/simple-top-navigation.component';

@Component({
  selector: 'app-list-delivery',
  templateUrl: './list-delivery-drivers.component.html',
  styleUrls: ['./list-delivery-drivers.component.scss'],
  standalone: true,
  imports: [
    SimpleTopNavigationComponent,
    NgIf,
    TableUIComponent,
    GridUIComponent,
  ],
})
export class ListDeliveryDriversComponent {
  displayMode: string = 'LIST';
  currentSearch: string = '';

  constructor(private _router: Router) {}

  toggleViewMode(event: any) {
    this.displayMode = event;
  }

  onTopbarAction(event: any) {
    this._router.navigate([routeMap.delivery.create]);
  }

  goDetails(event: any) {
    const id = event.id;
    this._router.navigate([routeMap.delivery.show, id]);
  }

  handleSearch(event: any) {
    this.currentSearch = event;
  }

  goEdit(event: any) {
    const id = event.id;
    this._router.navigate([routeMap.delivery.edit, id]);
  }
}
