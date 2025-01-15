import { Routes } from '@angular/router';
import { deliveryManDetailsResolver } from 'src/app/resolvers/delivery-man-details.resolver';
import { deliveryManListResolver } from 'src/app/resolvers/delivery-man-list.resolver';

export default [
  {
    path: '',
    redirectTo: 'list',
    pathMatch: 'full',
  },
  {
    path: 'list',
    loadComponent: () =>
      import('./list-delivery-drivers/list-delivery-drivers.component').then(
        (module) => module.ListDeliveryDriversComponent
      ),
    resolve: { data: deliveryManListResolver },
  },
  {
    path: 'create',
    loadComponent: () =>
      import('./add-delivery-drivers/add-delivery-drivers.component').then(
        (module) => module.AddDeliveryDriversComponent
      ),
  },
  {
    path: 'show/:id',
    loadComponent: () =>
      import(
        './details-delivery-drivers/details-delivery-drivers.component'
      ).then((module) => module.DetailsDeliveryDriversComponent),
    resolve: { data: deliveryManDetailsResolver },
  },
  {
    path: 'edit/:id',
    loadComponent: () =>
      import('./edit-delivery-drivers/edit-delivery-drivers.component').then(
        (module) => module.EditDeliveryDriversComponent
      ),
    resolve: { data: deliveryManDetailsResolver },
  },
] as Routes;
