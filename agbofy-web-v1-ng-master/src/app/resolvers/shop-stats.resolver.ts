import {
  ActivatedRouteSnapshot,
  ResolveFn,
  RouterStateSnapshot,
} from '@angular/router';
import { ShopAccountService } from '../services/shop-account.service';
import { inject } from '@angular/core';

export const shopStatsResolver: ResolveFn<any> = (
  route: ActivatedRouteSnapshot,
  state: RouterStateSnapshot
) => {
  return inject(ShopAccountService).getStats();
};
