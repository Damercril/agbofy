import { Component } from '@angular/core';
import { NzModalRef } from 'ng-zorro-antd/modal';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
    selector: 'app-active-shop-modal',
    templateUrl: './active-shop-modal.component.html',
    styleUrls: ['./active-shop-modal.component.scss'],
    standalone: true,
    imports: [NzButtonModule, NzWaveModule],
})
export class ActiveShopModalComponent {
  constructor(private modalRef: NzModalRef) {}

  onCancel() {
    this.modalRef.close();
  }
  onSubmit() {
    this.modalRef.close({
      confirmed: true,
    });
  }
}
