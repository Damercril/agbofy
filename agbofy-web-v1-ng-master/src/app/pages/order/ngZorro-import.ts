import { CommonModule } from '@angular/common';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzGridModule } from 'ng-zorro-antd/grid';
import { NzIconModule } from 'ng-zorro-antd/icon';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzModalModule } from 'ng-zorro-antd/modal';
import { NzPaginationModule } from 'ng-zorro-antd/pagination';
import { NzTableModule } from 'ng-zorro-antd/table';
import { NzTagModule } from 'ng-zorro-antd/tag';
import { NzTimelineModule } from 'ng-zorro-antd/timeline';
import { TableUIComponent } from '../category/ui/table-ui/table-ui.component';
import { GridUiItemComponent } from './components/UI/grid-ui/grid-ui-item/grid-ui-item.component';
import { GridUIComponent } from './components/UI/grid-ui/grid-ui.component';
import { LocationUIComponent } from './components/UI/location-ui/location-ui.component';
import { MapUIComponent } from './components/UI/map-ui/map-ui.component';
import { OrderArticleItemComponent } from './components/UI/order-article-item/order-article-item.component';
import { TopnavigationUIComponent } from './components/UI/topnavigation-ui/topnavigation-ui.component';
import { StatsComponent } from './components/stats/stats.component';
import { OrderDetailsComponent } from './order-details/order-details.component';
import { OrderListComponent } from './order-list/order-list.component';

export default [
  CommonModule,
  NzTagModule,
  NzGridModule,
  NzTableModule,
  NzIconModule,
  NzButtonModule,
  NzTimelineModule,
  NzInputModule,
  NzModalModule,
  NzPaginationModule,
  OrderListComponent,
  OrderDetailsComponent,
  GridUiItemComponent,
  LocationUIComponent,
  MapUIComponent,
  TableUIComponent,
  TopnavigationUIComponent,
  StatsComponent,
  GridUIComponent,
  OrderArticleItemComponent,
];
