import { Routes } from '@angular/router';
import { notificationListResolver } from 'src/app/resolvers/notification-list.resolver';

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
    resolve: { datas: notificationListResolver },
    loadComponent: () =>
      import('./notification-list/notification-list.component').then(
        (module) => module.NotificationListComponent
      ),
  },
] as Routes;
