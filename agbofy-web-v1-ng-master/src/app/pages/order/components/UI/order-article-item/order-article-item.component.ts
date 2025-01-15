import { Component, Input, OnInit } from '@angular/core';
import { IArticleCart, IOrder } from 'src/app/interfaces/iorder';
import { NgStyle, CurrencyPipe } from '@angular/common';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { Router } from '@angular/router';
import { routeMap } from 'src/app/utils/routeMap';

@Component({
  selector: 'app-order-article-item',
  templateUrl: './order-article-item.component.html',
  styleUrls: ['./order-article-item.component.scss'],
  standalone: true,
  imports: [NzGridModule, NgStyle, CurrencyPipe],
})
export class OrderArticleItemComponent implements OnInit {
  @Input('articleDetails') articleDetails!: IArticleCart;
  haveMultipleImage: boolean = false;

  constructor(private _router: Router) {}

  ngOnInit(): void {}

  goDetails() {
    this._router.navigate([
      routeMap.catalog.show,
      this.articleDetails.articleId,
    ]);
  }
}
