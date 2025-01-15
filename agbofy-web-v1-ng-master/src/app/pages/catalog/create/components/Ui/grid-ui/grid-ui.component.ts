import { Component, Input, OnChanges, SimpleChanges } from '@angular/core';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { Subscription } from 'rxjs';
import { Pagination } from 'src/app/abstracts/Pagination';
import { ICatalog } from 'src/app/interfaces/icatalog';
import { CatalogService } from 'src/app/services/catalog.service';
import { ModalService } from 'src/app/services/modal.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { ProductItemComponent } from '../../../../../../shared/product-item/product-item.component';
import { NgFor } from '@angular/common';

@Component({
  selector: 'app-grid-ui',
  templateUrl: './grid-ui.component.html',
  styleUrls: ['./grid-ui.component.scss'],
  standalone: true,
  imports: [NgFor, ProductItemComponent],
})
export class GridUIComponent extends Pagination implements OnChanges {
  private _subscription: Subscription = new Subscription();
  isLoading: boolean = false;

  @Input('currentSearch') currentSearch: string = '';

  listOfData: ICatalog[] = [];
  constructor(
    private _router: Router,
    private _service: CatalogService,
    private _notificationService: NzNotificationService,
    private _modal: ModalService
  ) {
    super();
    this.getAllData();
  }
  ngOnInit(): void {}

  ngOnChanges(changes: SimpleChanges): void {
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

    this._service
      .getAllFiltered(this.pageIndex, this.pageSize, this.currentSearch)
      .subscribe({
        next: (response) => {
          if (
            response.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 ||
            response.statusCode === API_RESPONSE_STATUS.SUCCESS
          ) {
            this.isLoading = false;
          }
        },
      });
  }

  getAllData() {
    this.isLoading = true;
    this._subscription.add(
      this._service.AllFiltered$.subscribe({
        next: (res) => {
          this.listOfData = res.items;
          this.total = res.total;
          this.isLoading = false;
        },
      })
    );
  }

  ngOnDestroy(): void {
    this._subscription.unsubscribe();
  }

  goDetails(event: any) {
    this._router.navigate([routeMap.catalog.show, event]);
  }
}
