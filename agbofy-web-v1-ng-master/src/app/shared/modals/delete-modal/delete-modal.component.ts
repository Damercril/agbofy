import { Component } from '@angular/core';
import { NzModalRef } from 'ng-zorro-antd/modal';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
  selector: 'app-delete-modal',
  templateUrl: './delete-modal.component.html',
  styleUrls: ['./delete-modal.component.scss'],
  standalone: true,
  imports: [NzButtonModule, NzWaveModule],
})
export class DeleteModalComponent {
  description: string =
    'Cliquez sur le bouton confirmer pour supprimer cette donnée.';
  title: string = 'Attention';
  constructor(private modalRef: NzModalRef) {
    const dataChild = this.modalRef.getConfig().nzData;
    if (dataChild.title !== '' || dataChild.title) {
      this.title = dataChild.title;
    }
    if (dataChild.description !== '' || dataChild.description) {
      this.description = dataChild.description;
    }
  }

  onCancel() {
    this.modalRef.close();
  }
  onSubmit() {
    this.modalRef.close({
      confirmed: true,
    });
  }
}
