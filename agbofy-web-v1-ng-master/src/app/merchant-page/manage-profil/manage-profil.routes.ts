import { Routes } from '@angular/router';

export default [
  {
    path: '',
    redirectTo: 'show',
    pathMatch: 'full',
  },
  {
    path: 'show',
    loadComponent: () =>
      import('./profile/profile.component').then(
        (module) => module.ProfileComponent
      ),
  },
  {
    path: 'edit',
    loadChildren: () =>
      import('./edit/edit.component').then((module) => module.EditComponent),
  },
] as Routes;
