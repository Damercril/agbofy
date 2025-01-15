import {
  ActivatedRouteSnapshot,
  ResolveFn,
  RouterStateSnapshot,
} from '@angular/router';
import { DeliveryManService } from '../services/delivery-man.service';
import { inject } from '@angular/core';

export const deliveryManDetailsResolver: ResolveFn<any> = (
  route: ActivatedRouteSnapshot,
  state: RouterStateSnapshot
) => {
  return inject(DeliveryManService).getOne(route.paramMap.get('id')!);
};
