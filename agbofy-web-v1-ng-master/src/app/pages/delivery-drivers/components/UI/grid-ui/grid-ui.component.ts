import { Component, Input, OnChanges, SimpleChanges } from '@angular/core';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { Subscription } from 'rxjs';
import { Pagination } from 'src/app/abstracts/Pagination';
import { IDeliveryMan } from 'src/app/interfaces/idelivery-man';
import { DeliveryManService } from 'src/app/services/delivery-man.service';
import { ModalService } from 'src/app/services/modal.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { DeliveryManCardComponent } from '../components/delivery-man-card/delivery-man-card.component';
import { NgFor } from '@angular/common';
import { NzPaginationModule } from 'ng-zorro-antd/pagination';
import { NzGridModule } from 'ng-zorro-antd/grid';

@Component({
  selector: 'app-grid-ui',
  templateUrl: './grid-ui.component.html',
  styleUrls: ['./grid-ui.component.scss'],
  standalone: true,
  imports: [NgFor, NzPaginationModule, NzGridModule, DeliveryManCardComponent],
})
export class GridUIComponent extends Pagination implements OnChanges {
  private _subscription: Subscription = new Subscription();
  isLoading: boolean = false;
  @Input('currentSearch') currentSearch: string = '';

  listOfData: IDeliveryMan[] = [];

  constructor(
    private _router: Router,
    private _service: DeliveryManService,
    private _notificationService: NzNotificationService,
    private _modal: ModalService
  ) {
    super();
    this.getAllData();
  }
  ngOnInit(): void {}

  ngOnDestroy(): void {
    this._subscription.unsubscribe();
  }

  ngOnChanges(changes: SimpleChanges): void {
    if (
      changes['currentCategory'] &&
      changes['currentCategory'].currentValue !==
        changes['currentCategory'].previousValue
    ) {
      this.reloadData();
    }

    if (
      changes['currentSearch'] &&
      changes['currentSearch'].currentValue !==
        changes['currentSearch'].previousValue
    ) {
      this.reloadData();
    }
  }
  public override reloadData(): void {
    this.isLoading = true;
    this.search = this.currentSearch;

    this.getAllData();
  }

  getAllData() {
    this.isLoading = true;
    this._subscription.add(
      this._service
        .getAll(this.pageIndex, this.pageSize, this.currentSearch)
        .subscribe({
          next: (response) => {
            if (
              response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 ||
              response.statusCode === API_RESPONSE_STATUS.SUCCESS
            ) {
              this.isLoading = false;
              this.total = response.data.total;
              this.listOfData = response.data.items;
            }
          },
        })
    );
  }

  goDetails(event: any) {
    const id = event.id;

    this._router.navigate([routeMap.delivery.show, id]);
  }
}
