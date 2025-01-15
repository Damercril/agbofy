import { Component, EventEmitter, Input, Output } from '@angular/core';
import { IShop } from 'src/app/interfaces/IShop';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NgIf, NgStyle } from '@angular/common';

@Component({
    selector: 'app-shop-item',
    templateUrl: './shop-item.component.html',
    styleUrls: ['./shop-item.component.scss'],
    standalone: true,
    imports: [
        NgIf,
        NgStyle,
        NzButtonModule,
        NzWaveModule,
        NzIconModule,
    ],
})
export class ShopItemComponent {
  @Output('handleActiveShop') handleActiveShop: EventEmitter<any> =
    new EventEmitter();
  pictureUrl: string =
    'https://ui-avatars.com/api/?background=ff7c41&color=fff&bold=true&name=';

  @Input('shopData') shopData!: IShop;

  onActiveShop() {
    this.handleActiveShop.emit({
      id: this.shopData.id,
    });
  }
}
