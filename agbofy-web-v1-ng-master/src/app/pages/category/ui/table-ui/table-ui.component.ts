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
import { CategorieService } from 'src/app/services/categorie.service';
import { ModalService } from 'src/app/services/modal.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { NzPaginationModule } from 'ng-zorro-antd/pagination';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NgFor, NgIf, NgStyle } from '@angular/common';
import { NzTableModule } from 'ng-zorro-antd/table';

@Component({
  selector: 'app-table-ui',
  templateUrl: './table-ui.component.html',
  styleUrls: ['./table-ui.component.scss'],
  standalone: true,
  imports: [
    NzTableModule,
    NgIf,
    NgFor,
    NgStyle,
    NzIconModule,
    NzButtonModule,
    NzGridModule,
    NzPaginationModule,
  ],
})
export class TableUIComponent extends Pagination implements OnInit, OnChanges {
  @Input('currentSearch') currentSearch: string = '';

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
  private _subscription: Subscription = new Subscription();
  isLoading: boolean = false;

  listOfData: ICategory[] = [];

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

  ngOnChanges(changes: SimpleChanges): void {
    if (
      changes['currentSearch'] &&
      changes['currentSearch'].currentValue !==
        changes['currentSearch'].previousValue
    ) {
      this.reloadData();
    }
    console.log(changes);
  }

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

  ngOnDestroy(): void {
    this._subscription.unsubscribe();
  }

  goEdit(id: string) {
    this._router.navigate([routeMap.category.edit, id]);
  }
  goDetails(id: string) {
    this._router.navigate([routeMap.category.show, id]);
  }

  onDelete(id: string) {
    this._modal.openDeleteModal().subscribe((result) => {
      console.log(result);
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
}
