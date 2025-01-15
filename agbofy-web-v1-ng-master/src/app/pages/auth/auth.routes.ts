import { Routes } from '@angular/router';

export default [
  {
    path: '',
    redirectTo: 'login',
    pathMatch: 'full',
  },
  {
    path: 'login',
    loadComponent: () =>
      import('./login/login.component').then((mod) => mod.LoginComponent),
  },
  {
    path: 'register',
    loadComponent: () =>
      import('./register/register.component').then(
        (module) => module.RegisterComponent
      ),
  },
  {
    path: 'forgot',
    loadComponent: () =>
      import('./forgot/forgot.component').then((fo) => fo.ForgotComponent),
  },
] as Routes;
