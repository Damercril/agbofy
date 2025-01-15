import { Injectable } from '@angular/core';
import { Subject } from 'rxjs';
import { NzModalService } from 'ng-zorro-antd/modal';
import { ActiveShopModalComponent } from '../shared/modals/active-shop-modal/active-shop-modal.component';
import { DeleteModalComponent } from '../shared/modals/delete-modal/delete-modal.component';
import { ShopAccountCreationModalComponent } from '../shared/modals/shop-account-creation-modal/shop-account-creation-modal.component';
import { ChooseDeliveryManComponent } from '../shared/modals/choose-delivery-man/choose-delivery-man.component';
import { ChangeOrderStatusComponent } from '../shared/modals/change-order-status/change-order-status.component';
import { PublishAppModalComponent } from '../shared/modals/publish-app-modal/publish-app-modal.component';

@Injectable({
  providedIn: 'root',
})
export class ModalService {
  constructor(private _modalService: NzModalService) {}

  openConfirmActive(
    title: string = 'Connexion compte boutique',
    description: string = 'Vous êtes sur le point de vous connecter à cette boutique. Continuer ?'
  ) {
    const modalRef = this._modalService.create<ActiveShopModalComponent, any>({
      nzContent: ActiveShopModalComponent,
      nzWidth: 500,

      nzFooter: null,
      nzMaskClosable: false,
      nzTitle: title,
      nzClosable: true,
      nzClassName: 'no-radius',
      nzData: {
        title: title,
        description: description,
      },
      nzBodyStyle: { padding: '0px' },
    });

    const resultSubject = new Subject<any>();
    modalRef.afterClose.subscribe((result: any) => {
      resultSubject.next(result);
      resultSubject.complete();
    });

    return resultSubject.asObservable();
  }
  openDeleteModal(
    title: string = 'Suppression de donnée',
    description: string = 'Vous êtes sur le point de supprimer cette donnée. Continuer ?'
  ) {
    const modalRef = this._modalService.create<DeleteModalComponent, any>({
      nzContent: DeleteModalComponent,
      nzWidth: 500,
      nzFooter: null,
      nzMaskClosable: false,
      nzTitle: title,
      nzClosable: true,
      nzClassName: 'no-radius',
      nzData: {
        title: title,
        description: description,
      },
      nzBodyStyle: { padding: '0px' },
    });

    const resultSubject = new Subject<any>();
    modalRef.afterClose.subscribe((result: any) => {
      resultSubject.next(result);
      resultSubject.complete();
    });

    return resultSubject.asObservable();
  }

  successShopCreation(
    title: string | null = null,
    description: string | null = null
  ) {
    const modalRef = this._modalService.create<
      ShopAccountCreationModalComponent,
      any
    >({
      nzContent: ShopAccountCreationModalComponent,
      nzWidth: 500,
      nzFooter: null,
      nzMaskClosable: false,
      nzTitle: '',
      nzClosable: true,
      nzClassName: 'no-radius',
      nzBodyStyle: { padding: '0px' },
      nzData: {
        title: title,
        description: description,
      },
    });

    const resultSubject = new Subject<any>();
    modalRef.afterClose.subscribe((result: any) => {
      resultSubject.next(result);
      resultSubject.complete();
    });

    return resultSubject.asObservable();
  }

  changeOrderStatus() {
    const modalRef = this._modalService.create<ChangeOrderStatusComponent, any>(
      {
        nzContent: ChangeOrderStatusComponent,
        nzWidth: 500,
        nzFooter: null,
        nzMaskClosable: false,
        nzTitle: 'Changer le statut de cette commande',
        nzClosable: true,
        nzClassName: 'no-radius',
        nzBodyStyle: { padding: '0px' },
      }
    );

    const resultSubject = new Subject<any>();
    modalRef.afterClose.subscribe((result: any) => {
      resultSubject.next(result);
      resultSubject.complete();
    });

    return resultSubject.asObservable();
  }

  selectDeliveryMan() {
    const modalRef = this._modalService.create<ChooseDeliveryManComponent, any>(
      {
        nzContent: ChooseDeliveryManComponent,
        nzWidth: 500,
        nzFooter: null,
        nzMaskClosable: false,
        nzTitle: 'Assigner un livreur a cette commande',
        nzClosable: true,
        nzClassName: 'no-radius',
        nzBodyStyle: { padding: '0px' },
      }
    );

    const resultSubject = new Subject<any>();
    modalRef.afterClose.subscribe((result: any) => {
      resultSubject.next(result);
      resultSubject.complete();
    });

    return resultSubject.asObservable();
  }
  onPublish() {
    const modalRef = this._modalService.create<PublishAppModalComponent, any>({
      nzContent: PublishAppModalComponent,
      nzWidth: 800,
      nzFooter: null,
      nzMaskClosable: false,
      nzTitle: '',
      nzClosable: true,
      nzClassName: 'no-radius',
      nzBodyStyle: { padding: '0px' },
    });

    const resultSubject = new Subject<any>();
    modalRef.afterClose.subscribe((result: any) => {
      resultSubject.next(result);
      resultSubject.complete();
    });

    return resultSubject.asObservable();
  }
}
