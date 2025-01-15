import { Component, Input, OnInit } from '@angular/core';
import { NzModalRef } from 'ng-zorro-antd/modal';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NgIf } from '@angular/common';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzButtonModule } from 'ng-zorro-antd/button';

@Component({
    selector: 'app-shop-account-creation-modal',
    templateUrl: './shop-account-creation-modal.component.html',
    styleUrls: ['./shop-account-creation-modal.component.scss'],
    standalone: true,
    imports: [
        NzButtonModule,
        NzIconModule,
        NgIf,
        NzWaveModule,
    ],
})
export class ShopAccountCreationModalComponent implements OnInit {
  @Input('title') title: string | null = null;
  @Input('description') description: string | null = null;

  constructor(private _modal: NzModalRef) {}
  ngOnInit(): void {
    this.title = this._modal.getConfig().nzData.title;
    this.description = this._modal.getConfig().nzData.description;

    console.log(this.title);
  }

  onClose() {
    this._modal.close();
  }

  onSubmit() {
    this._modal.close({
      continue: true,
    });
  }
}
