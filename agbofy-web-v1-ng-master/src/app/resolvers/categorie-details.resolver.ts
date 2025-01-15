import {
  ActivatedRouteSnapshot,
  ResolveFn,
  RouterStateSnapshot,
} from '@angular/router';
import { CategorieService } from '../services/categorie.service';
import { inject } from '@angular/core';

export const categorieDetailsResolver: ResolveFn<any> = (
  route: ActivatedRouteSnapshot,
  state: RouterStateSnapshot
) => {
  return inject(CategorieService).getOne(route.paramMap.get('id')!);
};
