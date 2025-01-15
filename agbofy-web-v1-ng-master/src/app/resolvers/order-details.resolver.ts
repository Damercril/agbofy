import {
  ActivatedRouteSnapshot,
  ResolveFn,
  RouterStateSnapshot,
} from '@angular/router';
import { OrderService } from '../services/order.service';
import { inject } from '@angular/core';

export const orderDetailsResolver: ResolveFn<any> = (
  route: ActivatedRouteSnapshot,
  state: RouterStateSnapshot
) => {
  return inject(OrderService).getOne(route.paramMap.get('id')!);
};
