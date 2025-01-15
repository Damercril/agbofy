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
import { IDeliveryMan } from 'src/app/interfaces/idelivery-man';
import { DeliveryManService } from 'src/app/services/delivery-man.service';
import { ModalService } from 'src/app/services/modal.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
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
    NgFor,
    NgIf,
    NgStyle,
    NzIconModule,
    NzButtonModule,
    NzGridModule,
    NzPaginationModule,
  ],
})
export class TableUIComponent extends Pagination implements OnChanges {
  @Output('onNavigateEditPage') onNavigateEditPage: EventEmitter<any> =
    new EventEmitter();

  @Output('onNavigateDetailsPage') onNavigateDetailsPage: EventEmitter<any> =
    new EventEmitter();
  @Input('currentSearch') currentSearch: string = '';

  colums = [
    {
      label: 'Image',
      width: '80px',
      key: '',
    },
    {
      label: 'Nom',
      width: null,
      key: '',
    },
    {
      label: 'Email',
      width: null,
      key: '',
    },
    {
      label: 'Contact',
      width: null,
      key: '',
    },
    {
      label: 'Statut',
      width: null,
      key: '',
    },
  ];
  pictureUrl: string | any = 'https://ui-avatars.com/api/?name=';
  private _subscription: Subscription = new Subscription();
  isLoading: boolean = false;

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

  ngOnDestroy(): void {
    this._subscription.unsubscribe();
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

  onEdit(id: string) {
    this.onNavigateEditPage.emit({
      id,
    });
  }
  onDetails(id: string) {
    this.onNavigateDetailsPage.emit({
      id,
    });
  }
}
