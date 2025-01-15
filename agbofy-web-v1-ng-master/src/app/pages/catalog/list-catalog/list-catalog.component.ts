import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { routeMap } from 'src/app/utils/routeMap';
import { DeviceEmulatorComponent } from '../../../shared/device-emulator/device-emulator.component';
import { NzDrawerModule } from 'ng-zorro-antd/drawer';
import { NzWaveModule } from 'ng-zorro-antd/core/wave';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzAffixModule } from 'ng-zorro-antd/affix';
import { GridUIComponent } from '../create/components/Ui/grid-ui/grid-ui.component';
import { TableUIComponent } from '../create/components/Ui/table-ui/table-ui.component';
import { NgIf } from '@angular/common';
import { TopNavigationComponent } from '../create/components/Ui/top-navigation/top-navigation.component';

@Component({
  selector: 'app-list-catalog',
  templateUrl: './list-catalog.component.html',
  styleUrls: ['./list-catalog.component.scss'],
  standalone: true,
  imports: [
    TopNavigationComponent,
    NgIf,
    TableUIComponent,
    GridUIComponent,
    NzAffixModule,
    NzButtonModule,
    NzWaveModule,
    NzDrawerModule,
    DeviceEmulatorComponent,
  ],
})
export class ListCatalogComponent {
  displayMode: string = 'LIST';
  currentCategory: string = '';
  currentSearch: string = '';
  constructor(private _router: Router) {}

  //Gestion de comment afficher les articles grilles/Liste
  deviceVisible = false;

  toggleEmulator(event: boolean) {
    if (event) this.open();
    else this.close();
  }

  open(): void {
    this.deviceVisible = true;
  }

  close(): void {
    this.deviceVisible = false;
  }

  toggleViewMode(event: any) {
    this.displayMode = event;
  }

  onSelectCategory(event: any) {
    this.currentCategory = event;
  }

  goCreate(event: any) {
    this._router.navigate([routeMap.catalog.create]);
  }

  handleSearch(e: any) {
    this.currentSearch = e;
  }

  goEdit(event: any) {
    const id = event.id;
    this._router.navigate([routeMap.catalog.edit, id]);
  }
}
