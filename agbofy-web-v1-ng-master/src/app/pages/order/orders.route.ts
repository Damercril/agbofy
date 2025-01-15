import { Routes } from '@angular/router';
import { orderDetailsResolver } from 'src/app/resolvers/order-details.resolver';
import { orderListResolver } from 'src/app/resolvers/order-list.resolver';

export default [
  {
    path: '',
    redirectTo: 'list',
    pathMatch: 'full',
  },
  {
    path: 'list',
    data: {
      breadcrumb: 'Liste',
    },
    loadComponent: () =>
      import('./order-list/order-list.component').then(
        (module) => module.OrderListComponent
      ),
    resolve: { data: orderListResolver },
  },
  {
    path: 'show/:id',
    data: {
      breadcrumb: 'Détails',
    },
    loadComponent: () =>
      import('./order-details/order-details.component').then(
        (module) => module.OrderDetailsComponent
      ),
    resolve: { data: orderDetailsResolver },
  },
] as Routes;
