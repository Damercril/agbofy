import { Routes } from '@angular/router';

export default [
  {
    path: '',
    redirectTo: 'list',
    pathMatch: 'full',
  },
  {
    path: 'list',
    loadComponent: () =>
      import('./list-works/list-works.component').then(
        (module) => module.ListWorksComponent
      ),

    data: {
      breadcrumb: 'liste',
    },
  },
] as Routes;
