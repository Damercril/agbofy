import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { Subscription } from 'rxjs';
import { Pagination } from 'src/app/abstracts/Pagination';
import { ICategory } from 'src/app/interfaces/icategory';
import { CategorieService } from 'src/app/services/categorie.service';
import { ModalService } from 'src/app/services/modal.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { CategorieItemComponent } from '../../../../shared/categorie-item/categorie-item.component';
import { NgFor } from '@angular/common';

@Component({
    selector: 'app-grid-ui',
    templateUrl: './grid-ui.component.html',
    styleUrls: ['./grid-ui.component.scss'],
    standalone: true,
    imports: [NgFor, CategorieItemComponent],
})
export class GridUiComponent extends Pagination {
  private _subscription: Subscription = new Subscription();
  isLoading: boolean = false;
  listOfData: ICategory[] = [];
  currentSearch: string = '';
  constructor(
    private _router: Router,
    private _service: CategorieService,
    private _notificationService: NzNotificationService,
    private _modal: ModalService
  ) {
    super();
    this.getAllData();
  }
  ngOnInit(): void {}

  public override reloadData(): void {
    this.isLoading = true;
    this.search = this.currentSearch;

    this._service
      .getAll(this.pageIndex, this.pageSize, this.currentSearch)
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
      this._service.allData$.subscribe({
        next: (res) => {
          this.listOfData = res.items;
          this.total = res.total;
          this.isLoading = false;
        },
      })
    );
  }

  goDetails(id: string) {
    this._router.navigate([routeMap.category.show, id]);
  }
}
