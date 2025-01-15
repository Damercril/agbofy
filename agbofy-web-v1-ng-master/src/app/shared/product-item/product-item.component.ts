import { Component, EventEmitter, Input, OnInit, Output } from '@angular/core';
import { ICatalog } from 'src/app/interfaces/icatalog';
import { NzTagModule } from 'ng-zorro-antd/tag';
import { NgStyle, NgIf, CurrencyPipe } from '@angular/common';

@Component({
    selector: 'app-product-item',
    templateUrl: './product-item.component.html',
    styleUrls: ['./product-item.component.scss'],
    standalone: true,
    imports: [
        NgStyle,
        NgIf,
        NzTagModule,
        CurrencyPipe,
    ],
})
export class ProductItemComponent implements OnInit {
  @Input('catalogData') catalogData!: ICatalog;
  pictureUrl: string | any = 'https://ui-avatars.com/api/?name=';
  @Output('goDetails') goDetails: EventEmitter<any> = new EventEmitter();

  ngOnInit(): void {
    if (this.catalogData.images.length > 0) {
      this.pictureUrl = this.catalogData.images[0];
    } else {
      this.pictureUrl =
        this.pictureUrl + this.catalogData?.name?.fr?.slice(0, 2);
    }
  }

  onDetails() {
    this.goDetails.emit(this.catalogData.id);
  }
}
