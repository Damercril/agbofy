import { Routes } from '@angular/router';
import { categorieDetailsResolver } from 'src/app/resolvers/categorie-details.resolver';
import { categorieListResolver } from 'src/app/resolvers/categorie-list.resolver';

export default [
  {
    path: '',
    redirectTo: 'list',
    pathMatch: 'full',
  },
  {
    path: 'list',
    loadComponent: () =>
      import('./list-category/list-category.component').then(
        (module) => module.ListCategoryComponent
      ),
    data: {
      breadcrumb: 'liste',
    },
    resolve: {
      data: categorieListResolver,
    },
  },
  {
    path: 'create',
    loadComponent: () =>
      import('./create-category/create-category.component').then(
        (module) => module.CreateCategoryComponent
      ),
    data: {
      breadcrumb: 'Ajout',
    },
  },
  {
    path: 'edit/:id',
    loadComponent: () =>
      import('./edit-categorie/edit-categorie.component').then(
        (module) => module.EditCategorieComponent
      ),
    data: {
      breadcrumb: 'Edition',
    },
    resolve: { data: categorieDetailsResolver },
  },
  {
    path: 'show/:id',
    loadComponent: () =>
      import('./details-categorie/details-categorie.component').then(
        (module) => module.DetailsCategorieComponent
      ),
    data: {
      breadcrumb: 'Détails',
    },
    resolve: { data: categorieDetailsResolver },
  },
] as Routes;
