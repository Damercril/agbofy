import {
  Component,
  Input,
  OnChanges,
  OnInit,
  SimpleChanges,
} from '@angular/core';
import { Router } from '@angular/router';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { NzPaginationModule } from 'ng-zorro-antd/pagination';
import { NzTableModule } from 'ng-zorro-antd/table';
import { NzTagModule } from 'ng-zorro-antd/tag';
import { Subscription } from 'rxjs';
import { Pagination } from 'src/app/abstracts/Pagination';
import { IOrder } from 'src/app/interfaces/iorder';
import { OrderStatusPipe } from 'src/app/pipes/order-status.pipe';
import { DeliveryManService } from 'src/app/services/delivery-man.service';
import { ModalService } from 'src/app/services/modal.service';
import { OrderService } from 'src/app/services/order.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';

@Component({
  selector: 'app-delivery-man-orders-filter',
  standalone: true,
  imports: [
    NzTableModule,
    NzPaginationModule,
    NzTagModule,
    OrderStatusPipe,
    NzGridModule,
    NzIconModule,
  ],
  templateUrl: './delivery-man-orders-filter.component.html',
  styleUrl: './delivery-man-orders-filter.component.scss',
})
export class DeliveryManOrdersFilterComponent
  extends Pagination
  implements OnInit, OnChanges
{
  colums = [
    {
      label: 'Client',
      width: '50px',

      key: '',
    },
    {
      label: 'Mode de paiement',
      width: '50px',

      key: '',
    },

    {
      label: 'Statut',
      width: '50px',
      key: '',
    },
  ];
  private _subscription: Subscription = new Subscription();
  isLoading: boolean = false;
  listOfData: IOrder[] = [];
  order: string = '';
  @Input('currentSearch') currentSearch: string = '';
  @Input('startDate') startDate: string = '';
  @Input('endDate') endDate: string = '';
  @Input('status') status: string = '';
  @Input('categoryId') categoryId: string = '';
  deliveryManId: string = '';
  constructor(
    private _router: Router,
    private _service: OrderService,
    private _deliveryService: DeliveryManService,
    private _notificationService: NzNotificationService,
    private _modal: ModalService
  ) {
    super();
    this._deliveryService.deliveryMan$.subscribe((res) => {
      this.deliveryManId = res.id;
    });
    this.getAllData();
  }
  ngOnChanges(changes: SimpleChanges): void {
    const propertiesToWatch = [
      'startDate',
      'endDate',
      'status',
      'categoryId',
      'currentSearch',
    ];

    for (const property of propertiesToWatch) {
      if (
        changes[property] &&
        changes[property].currentValue !== changes[property].previousValue
      ) {
        this.reloadData();
      }
    }
  }

  ngOnInit(): void {}

  public override reloadData(): void {
    this.isLoading = true;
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
          this.status,
          this.deliveryManId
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
