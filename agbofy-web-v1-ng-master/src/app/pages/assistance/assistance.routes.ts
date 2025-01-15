import { Routes } from '@angular/router';

export default [
  {
    path: '',
    redirectTo: 'home',
    pathMatch: 'full',
  },
  {
    path: 'home',
    loadComponent: () =>
      import('./assistance-home/assistance-home.component').then(
        (mod) => mod.AssistanceHomeComponent
      ),
  },
] as Routes;
