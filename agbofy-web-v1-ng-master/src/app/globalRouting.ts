import { Routes } from '@angular/router';
import { authGuard } from './guards/auth-guard.guard';
import { AdminAccountLayoutComponent } from './layouts/admin-account-layout/admin-account-layout.component';
import { AdminLayoutComponent } from './layouts/admin-layout/admin-layout.component';
import { merchantProfileResolver } from './resolvers/merchant-profile.resolver';
import { shopProfileResolver } from './resolvers/shop-profile.resolver';
import { shopStatsResolver } from './resolvers/shop-stats.resolver';

export const initialAppRoutes: Routes = [
  { path: '', redirectTo: 'auth', pathMatch: 'full' },

  {
    path: 'auth',
    title: 'Agbofy-Espace connexion',
    loadChildren: () => import('./pages/auth/auth.routes'),
  },

  {
    path: 'change-password/:token',
    loadComponent: () =>
      import(
        './pages/auth/change-password-page/change-password-page.component'
      ).then((mod) => mod.ChangePasswordPageComponent),
  },

  {
    path: 'merchant-account-dashboard',
    component: AdminAccountLayoutComponent,
    canActivate: [authGuard],
    resolve: { adminData: merchantProfileResolver },
    children: [
      {
        path: '',
        title: 'Compte Marchand Agbofy',
        loadChildren: () =>
          import('./merchant-page/merchant-page.route').then(
            (module) => module.merchantPageRoutes
          ),
      },
    ],
  },

  {
    path: '',
    component: AdminLayoutComponent,
    data: {
      breadcrumb: '',
    },
    title: 'Agbofy Marchand web',
    resolve: { data: shopProfileResolver, statsData: shopStatsResolver },
    canActivate: [authGuard],
    children: [
      {
        path: 'dashboard',
        data: {
          breadcrumb: 'Boutique',
        },

        loadComponent: () =>
          import('./pages/dashboard-home/dashboard-home.component').then(
            (module) => module.DashboardHomeComponent
          ),
      },
      {
        path: 'catalog',
        title: 'Articles',
        data: {
          breadcrumb: 'Mes produits',
        },
        loadChildren: () => import('./pages/catalog/catalog.routes'),
      },
      {
        path: 'category',
        data: {
          breadcrumb: 'Categorie',
        },
        title: 'Categorie des articles',
        loadChildren: () => import('./pages/category/category.routes'),
      },

      {
        path: 'delyvery',
        data: {
          breadcrumb: 'Livreur',
        },
        title: 'Livreurs',

        loadChildren: () =>
          import('./pages/delivery-drivers/delivery-drivers.routes'),
      },

      {
        path: 'orders',
        title: 'Commandes',
        data: {
          breadcrumb: 'Commandes',
        },
        loadChildren: () => import('./pages/order/orders.route'),
      },

      {
        path: 'work',
        data: {
          breadcrumb: 'Heure ouverture',
        },

        loadChildren: () => import('./pages/works/work.routes'),
      },

      {
        path: 'notifications',
        data: {
          breadcrumb: 'Notifications',
        },
        title: 'Notifications',
        loadChildren: () =>
          import('./pages/notifications/notifications.routes'),
      },

      {
        path: 'marketing-messages',
        data: {
          breadcrumb: 'Notification',
        },
        loadComponent: () =>
          import(
            './pages/send-push-notification/send-push-notification.component'
          ).then((module) => module.SendPushNotificationComponent),
      },

      {
        path: 'settings',
        data: {
          breadcrumb: 'Paramètres',
        },
        loadComponent: () =>
          import('./pages/home-params/home-params.component').then(
            (module) => module.HomeParamsComponent
          ),
      },

      {
        path: 'my-applications',
        data: {
          breadcrumb: 'Mon application',
        },
        loadComponent: () =>
          import(
            './pages/my-application-preview/my-application-preview.component'
          ).then((module) => module.MyApplicationPreviewComponent),
      },
      {
        path: 'inventory',
        data: {
          breadcrumb: 'Inventaire',
        },
        loadChildren: () => import('./pages/inventory/inventory.routes'),
      },
      {
        path: 'assistance',
        data: {
          breadcrumb: 'Assistance',
        },
        loadChildren: () => import('./pages/assistance/assistance.routes'),
      },

      {
        path: 'merchant',
        data: {
          breadcrumb: 'Marchand',
        },
        loadComponent: () =>
          import('./pages/merchantProfile/profile/profile.component').then(
            (module) => module.ProfileComponent
          ),
      },
      {
        path: 'cgu',
        data: {
          breadcrumb: "Condition générale d'utilisation",
        },
        loadComponent: () =>
          import('./pages/merchantProfile/cgu/cgu.component').then(
            (module) => module.CguComponent
          ),
      },
      {
        path: 'edit-my-password',
        data: {
          breadcrumb: 'Modifier mon mot de passe',
        },
        loadComponent: () =>
          import(
            './pages/merchantProfile/edit-password/edit-password.component'
          ).then((module) => module.EditPasswordComponent),
      },

      {
        path: 'delete-merchant-account',
        data: {
          breadcrumb: 'Supprimer mon compte marchand',
        },
        loadComponent: () =>
          import(
            './pages/merchantProfile/delete-account/delete-account.component'
          ).then((module) => module.DeleteAccountComponent),
      },

      {
        path: 'subscription',
        data: {
          breadcrumb: 'Souscriptions',
        },

        loadComponent: () =>
          import('./pages/subscription/subscription.component').then(
            (module) => module.SubscriptionComponent
          ),
      },
      {
        path: '**',
        title: 'Page non trouvé',
        loadComponent: () =>
          import('./pages/not-found/not-found.component').then(
            (module) => module.NotFoundComponent
          ),
      },
    ],
  },
];
