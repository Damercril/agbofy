import { Component, Input } from '@angular/core';
import { IOrder } from 'src/app/interfaces/iorder';
import { OrderStatusPipe } from '../../../../../../pipes/order-status.pipe';
import { DatePipe } from '@angular/common';
import { NzTagModule } from 'ng-zorro-antd/tag';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { Router } from '@angular/router';
import { routeMap } from 'src/app/utils/routeMap';

@Component({
  selector: 'app-grid-ui-item',
  templateUrl: './grid-ui-item.component.html',
  styleUrls: ['./grid-ui-item.component.scss'],
  standalone: true,
  imports: [
    NzIconModule,
    NzButtonModule,
    NzTagModule,
    DatePipe,
    OrderStatusPipe,
  ],
})
export class GridUiItemComponent {
  @Input('data') data!: IOrder;

  constructor(private _router: Router) {}

  goDetails() {
    this._router.navigate([routeMap.orders.details, this.data.id]);
  }
}
