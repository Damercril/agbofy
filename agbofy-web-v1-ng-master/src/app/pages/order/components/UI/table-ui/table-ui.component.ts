import {
  Component,
  Input,
  OnChanges,
  OnInit,
  SimpleChanges,
} from '@angular/core';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { Subscription } from 'rxjs';
import { Pagination } from 'src/app/abstracts/Pagination';
import { ICategory } from 'src/app/interfaces/icategory';
import { IOrder } from 'src/app/interfaces/iorder';
import { CategorieService } from 'src/app/services/categorie.service';
import { ModalService } from 'src/app/services/modal.service';
import { OrderService } from 'src/app/services/order.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { OrderStatusPipe } from '../../../../../pipes/order-status.pipe';
import { NzPaginationModule } from 'ng-zorro-antd/pagination';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzTagModule } from 'ng-zorro-antd/tag';
import { NgFor } from '@angular/common';
import { NzTableModule } from 'ng-zorro-antd/table';

@Component({
  selector: 'app-table-ui',
  templateUrl: './table-ui.component.html',
  styleUrls: ['./table-ui.component.scss'],
  standalone: true,
  imports: [
    NzTableModule,
    NgFor,
    NzTagModule,
    NzIconModule,
    NzButtonModule,
    NzGridModule,
    NzPaginationModule,
    OrderStatusPipe,
  ],
})
export class TableUIComponent extends Pagination implements OnInit, OnChanges {
  colums = [
    {
      label: 'Client',
      width: '80px',
      key: '',
    },
    {
      label: 'Mode de paiement',
      width: null,
      key: '',
    },
    {
      label: 'Ville client',
      width: null,
      key: '',
    },
    {
      label: 'Total articles',
      width: null,
      key: '',
    },
    {
      label: 'Statut',
      width: null,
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
  @Input('status') status: string = 'CREATED';
  @Input('categoryId') categoryId: string = '';

  constructor(
    private _router: Router,
    private _service: OrderService,
    private _notificationService: NzNotificationService,
    private _modal: ModalService
  ) {
    super();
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
