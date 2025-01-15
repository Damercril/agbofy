import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { merchantRouteMap } from 'src/app/utils/merchantRouteMap';
import { GridUIComponent } from '../components/ui/grid-ui/grid-ui.component';
import { NgIf } from '@angular/common';

@Component({
    selector: 'app-merchant-dashboard',
    templateUrl: './merchant-dashboard.component.html',
    styleUrls: ['./merchant-dashboard.component.scss'],
    standalone: true,
    imports: [NgIf, GridUIComponent],
})
export class MerchantDashboardComponent {
  displayMode: string = 'GRID';

  constructor(private _router: Router) {}

  toggleViewMode(event: any) {
    this.displayMode = event;
  }

  goCreate(event: any) {
    this._router.navigate([merchantRouteMap.shops.create]);
  }
}
