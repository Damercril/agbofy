import {
  ActivatedRouteSnapshot,
  ResolveFn,
  RouterStateSnapshot,
} from '@angular/router';
import { NotificationService } from '../services/notification.service';
import { inject } from '@angular/core';

export const notificationListResolver: ResolveFn<any> = (
  route: ActivatedRouteSnapshot,
  state: RouterStateSnapshot
) => {
  return inject(NotificationService).getAll();
};
