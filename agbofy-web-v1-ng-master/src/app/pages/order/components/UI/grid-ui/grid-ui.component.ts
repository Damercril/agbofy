import { Component, Input, OnChanges, SimpleChanges } from '@angular/core';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { Subscription } from 'rxjs';
import { Pagination } from 'src/app/abstracts/Pagination';
import { IOrder } from 'src/app/interfaces/iorder';
import { ModalService } from 'src/app/services/modal.service';
import { OrderService } from 'src/app/services/order.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { GridUiItemComponent } from './grid-ui-item/grid-ui-item.component';
import { NgFor } from '@angular/common';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzPaginationModule } from 'ng-zorro-antd/pagination';

@Component({
  selector: 'app-grid-ui',
  templateUrl: './grid-ui.component.html',
  styleUrls: ['./grid-ui.component.scss'],
  standalone: true,
  imports: [NgFor, GridUiItemComponent, NzGridModule, NzPaginationModule],
})
export class GridUIComponent extends Pagination implements OnChanges {
  private _subscription: Subscription = new Subscription();
  isLoading: boolean = false;
  listOfData: IOrder[] = [];
  @Input('currentSearch') currentSearch: string = '';
  @Input('startDate') startDate: string = '';
  @Input('endDate') endDate: string = '';
  @Input('status') status: string = 'CREATED';
  order: string = '';
  categoryId: string = '';
  constructor(private _router: Router, private _service: OrderService) {
    super();
    this.getAllData();
  }
  ngOnInit(): void {}

  ngOnChanges(changes: SimpleChanges): void {
    const propertiesToWatch = ['startDate', 'endDate', 'status', 'categoryId'];

    for (const property of propertiesToWatch) {
      if (
        changes[property] &&
        changes[property].currentValue !== changes[property].previousValue
      ) {
        this.reloadData();
      }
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
        .getAllFiltered(
          this.pageIndex,
          this.pageSize,
          this.currentSearch,
          this.order,
          this.categoryId,
          this.startDate,
          this.endDate,
          this.status
        )
        .subscribe({
          next: (response) => {
            if (
              response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 ||
              response.statusCode === API_RESPONSE_STATUS.SUCCESS
            ) {
              this.isLoading = false;
              this.listOfData = response.data.items;
              this.total = response.data.total;
            }
          },
        })
    );
  }

  ngOnDestroy(): void {
    this._subscription.unsubscribe();
  }

  onDetails(id: string) {
    this._router.navigate([routeMap.orders.details, id]);
  }
}
