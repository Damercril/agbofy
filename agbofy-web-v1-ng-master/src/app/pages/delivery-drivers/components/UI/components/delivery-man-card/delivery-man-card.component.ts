import { Component, EventEmitter, Input, OnInit, Output } from '@angular/core';
import { NzTagModule } from 'ng-zorro-antd/tag';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NgStyle } from '@angular/common';

@Component({
    selector: 'app-delivery-man-card',
    templateUrl: './delivery-man-card.component.html',
    styleUrls: ['./delivery-man-card.component.scss'],
    standalone: true,
    imports: [
        NgStyle,
        NzIconModule,
        NzButtonModule,
        NzTagModule,
    ],
})
export class DeliveryManCardComponent implements OnInit {
  pictureUrl: string | any = 'https://ui-avatars.com/api/?name=';

  @Output('onGoDetails') onGoDetails: EventEmitter<any> =
    new EventEmitter<any>();

  @Input('deliveryMan') deliveryMan: any;

  navigateDetails() {
    this.onGoDetails.emit({
      id: this.deliveryMan.id,
    });
  }

  ngOnInit(): void {
    if (this.deliveryMan.avatar) {
      this.pictureUrl = this.deliveryMan.avatar;
    } else {
      this.pictureUrl =
        this.pictureUrl + this.deliveryMan?.firstName?.slice(0, 2);
    }
  }
}
