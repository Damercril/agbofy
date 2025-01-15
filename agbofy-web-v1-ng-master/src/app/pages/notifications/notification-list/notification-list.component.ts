import { NzPaginationModule } from 'ng-zorro-antd/pagination';
import { Component, OnInit } from '@angular/core';
import { Router } from '@angular/router';
import { NzNotificationService } from 'ng-zorro-antd/notification';
import { Subscription } from 'rxjs';
import { Pagination } from 'src/app/abstracts/Pagination';
import { INotification } from 'src/app/interfaces/INotification';
import { ICategory } from 'src/app/interfaces/icategory';
import { CategorieService } from 'src/app/services/categorie.service';
import { ModalService } from 'src/app/services/modal.service';
import { NotificationService } from 'src/app/services/notification.service';
import { API_RESPONSE_STATUS } from 'src/app/utils/enum';
import { routeMap } from 'src/app/utils/routeMap';
import { NzTableModule } from 'ng-zorro-antd/table';
import { CommonModule } from '@angular/common';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NotificationEventPipe } from 'src/app/pipes/notification-event.pipe';
import { SimpleTopNavigationComponent } from 'src/app/shared/simple-top-navigation/simple-top-navigation.component';
import { TopNavigationUIComponent } from '../components/top-navigation-ui/top-navigation-ui.component';
@Component({
  selector: 'app-notification-list',
  templateUrl: './notification-list.component.html',
  styleUrls: ['./notification-list.component.scss'],
  standalone: true,
  imports: [
    NzTableModule,
    NzPaginationModule,
    CommonModule,
    NzGridModule,
    NzIconModule,
    NotificationEventPipe,
    SimpleTopNavigationComponent,
    TopNavigationUIComponent,
  ],
})
export class NotificationListComponent extends Pagination implements OnInit {
  colums = [
    {
      label: 'Type',
      width: null,
      key: '',
    },
    {
      label: 'Libelle',
      width: null,
      key: '',
    },
    {
      label: 'Client',
      width: null,
      key: '',
    },
    {
      label: 'Date',
      width: null,
      key: '',
    },
  ];
  private _subscription: Subscription = new Subscription();
  isLoading: boolean = false;
  currentSearch: string = '';

  listOfData: ICategory[] = [];
  notifications: INotification[] = [];

  constructor(
    private _router: Router,
    private _service: NotificationService,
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
              this.notifications = response.data.items;
            }
          },
        })
    );
  }

  ngOnDestroy(): void {
    this._subscription.unsubscribe();
  }

  goDetails(id: string) {
    this._router.navigate([routeMap.notifications.show, id]);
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
}
