import {
  ActivatedRouteSnapshot,
  ResolveFn,
  RouterStateSnapshot,
} from '@angular/router';
import { CatalogService } from '../services/catalog.service';
import { inject } from '@angular/core';

export const catalogDetailsResolver: ResolveFn<any> = (
  route: ActivatedRouteSnapshot,
  state: RouterStateSnapshot
) => {
  return inject(CatalogService).getOne(route.paramMap.get('id')!);
};
