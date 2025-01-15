import { Routes } from '@angular/router';

export default [
  {
    path: '',
    redirectTo: 'list',
    pathMatch: 'full',
  },
  {
    path: 'list',
    data: {
      breadcrumb: 'Accueil',
    },
    loadComponent: () =>
      import('./inventory-home/inventory-home.component').then(
        (module) => module.InventoryHomeComponent
      ),
  },
] as Routes;
