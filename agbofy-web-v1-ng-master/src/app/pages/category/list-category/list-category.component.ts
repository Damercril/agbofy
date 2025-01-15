import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { NzButtonSize } from 'ng-zorro-antd/button';
import { routeMap } from 'src/app/utils/routeMap';
import { GridUiComponent } from '../ui/grid-ui/grid-ui.component';
import { TableUIComponent } from '../ui/table-ui/table-ui.component';
import { NgIf } from '@angular/common';
import { TopNavigationComponent } from '../ui/top-navigation/top-navigation.component';

@Component({
  selector: 'app-list-category',
  templateUrl: './list-category.component.html',
  styleUrls: ['./list-category.component.scss'],
  standalone: true,
  imports: [TopNavigationComponent, NgIf, TableUIComponent, GridUiComponent],
})
export class ListCategoryComponent {
  displayMode: string = 'LIST';
  currentSearch: string = '';
  constructor(private _router: Router) {}
  //Gestion de comment afficher les articles grilles/Liste

  toggleViewMode(event: any) {
    this.displayMode = event;
  }

  goCreate(event: any) {
    this._router.navigate([routeMap.category.create]);
  }

  handleSearch(e: any) {
    this.currentSearch = e;
  }
}
