import { Routes } from '@angular/router';
import { catalogDetailsResolver } from 'src/app/resolvers/catalog-details.resolver';
import { catalogListResolver } from 'src/app/resolvers/catalog-list.resolver';

export default [
  {
    path: '',
    redirectTo: 'list',
    pathMatch: 'full',
  },
  {
    path: 'list',
    loadComponent: () =>
      import('./list-catalog/list-catalog.component').then(
        (module) => module.ListCatalogComponent
      ),
    data: {
      breadcrumb: 'liste',
    },
    resolve: { datas: catalogListResolver },
  },
  {
    path: 'create',
    loadComponent: () =>
      import('./create/create.component').then(
        (module) => module.CreateComponent
      ),
    data: {
      breadcrumb: 'Ajout',
    },
  },
  {
    path: 'show/:id',
    loadComponent: () =>
      import('./show/show.component').then((module) => module.ShowComponent),
    data: {
      breadcrumb: 'Détails',
    },
    resolve: { data: catalogDetailsResolver },
  },
  {
    path: 'edit/:id',
    loadComponent: () =>
      import('./edit-catalog/edit-catalog.component').then(
        (module) => module.EditCatalogComponent
      ),
    data: {
      breadcrumb: 'Edition',
    },
    resolve: { data: catalogDetailsResolver },
  },
] as Routes;
