import { Routes } from '@angular/router';

export const shopRoutes: Routes = [
  {
    path: '',
    redirectTo: 'list',
    pathMatch: 'full',
  },

  {
    path: 'create',
    loadComponent: () =>
      import('./shop-create/shop-create.component').then(
        (module) => module.ShopCreateComponent
      ),
  },
  {
    path: 'edit/:id',
    loadComponent: () =>
      import('./shop-edit/shop-edit.component').then(
        (module) => module.ShopEditComponent
      ),
  },
  {
    path: 'show/:id',
    loadComponent: () =>
      import('./shop-show/shop-show.component').then(
        (module) => module.ShopShowComponent
      ),
  },
];
