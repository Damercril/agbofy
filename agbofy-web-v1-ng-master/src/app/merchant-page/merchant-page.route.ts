import { Routes } from '@angular/router';
import { merchantShopsListResolver } from '../resolvers/merchant-shops-list.resolver';

export const merchantPageRoutes: Routes = [
  {
    path: '',
    redirectTo: 'dashboard',
    pathMatch: 'full',
  },

  {
    path: 'dashboard',
    loadComponent: () =>
      import('./merchant-dashboard/merchant-dashboard.component').then(
        (module) => module.MerchantDashboardComponent
      ),
    resolve: { datas: merchantShopsListResolver },
  },
  {
    path: 'shops',
    loadChildren: () =>
      import('./shop/shop.routes').then((module) => module.shopRoutes),
  },
  {
    path: 'profil',
    loadChildren: () => import('./manage-profil/manage-profil.routes'),
  },
];
