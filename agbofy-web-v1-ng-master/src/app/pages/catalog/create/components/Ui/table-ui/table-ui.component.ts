import {
  Component,
  EventEmitter,
  Input,
  OnChanges,
  Output,
  SimpleChanges,
} from '@angular/core';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { Subscription } from 'rxjs';
import { Pagination } from 'src/app/abstracts/Pagination';
import { ICatalog } from 'src/app/interfaces/icatalog';
import { ICategory } from 'src/app/interfaces/icategory';
import { CatalogService } from 'src/app/services/catalog.service';
import { ModalService } from 'src/app/services/modal.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { NzPaginationModule } from 'ng-zorro-antd/pagination';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NgFor, NgIf, CurrencyPipe } from '@angular/common';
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
    NzButtonModule,
    NzIconModule,
    NzGridModule,
    NzPaginationModule,
    CurrencyPipe,
  ],
})
export class TableUIComponent extends Pagination implements OnChanges {
  @Input('currentSearch') currentSearch: string = '';

  @Output('onNavigateEditPage') onNavigateEditPage: EventEmitter<any> =
    new EventEmitter();
  order: string = 'desc';
  columns = [
    {
      label: 'Image',
      width: '80px',
    },
    {
      label: 'Nom',
      width: null,
    },
    {
      label: 'Catégorie',
      width: null,
    },
    {
      label: 'Prix',
      width: null,
    },

    {
      label: 'Quantité',
      width: null,
    },
  ];

  private _subscription: Subscription = new Subscription();
  isLoading: boolean = false;

  listOfData: ICatalog[] = [];

  @Input('currentCategory') currentCategory: string = '';

  constructor(
    private _router: Router,
    private _service: CatalogService,
    private _notificationService: NzNotificationService,
    private _modal: ModalService
  ) {
    super();
    this.getAllData();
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
    console.log(changes);
  }
  ngOnInit(): void {}

  public override reloadData(): void {
    this.isLoading = true;
    this.search = this.currentSearch;

    this._service
      .getAllFiltered(
        this.pageIndex,
        this.pageSize,
        this.currentSearch,
        this.order,
        this.currentCategory
      )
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

  goEdit(id: string) {
    this._router.navigate([routeMap.catalog.edit, id]);
  }
  goDetails(id: string) {
    this._router.navigate([routeMap.catalog.show, id]);
  }

  onDelete(id: string) {
    this._modal.openDeleteModal().subscribe((result) => {
      if (result.confirmed) {
        this.deleteData(id);
      }
    });
  }

  deleteData(id: string) {
    this.isLoading = true;
    this._service.deleteOne(id).subscribe({
      next: (response: any) => {
        if (response.statusCode === API_RESPONSE_STATUS.SUCCESS) {
          this.isLoading = false;
          this._notificationService
            .success('Opération terminé', response.statusMessage)
            .onClose.subscribe(() => {
              window.location.reload();
            });
        } else {
          this.isLoading = false;

          this._notificationService.error('Erreur', response.statusMessage);
        }
      },
      error: (error) => {
        this._notificationService.error(
          'Erreur',
          'une erreur est survenue lors de la suppression'
        );
      },
    });
  }

  onEdit(id: string) {
    this.onNavigateEditPage.emit({
      id,
    });
  }
}
