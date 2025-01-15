import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable, catchError, throwError, tap } from 'rxjs';
import { environment } from '../environments/environment';
import { IPaginate } from '../interfaces/ipaginate';
import { IResponse } from '../interfaces/iresponse';
import { MESSAGE } from '../utils/constantes';
import { BaseService } from './base.service';
import { ISubscriptionPlan } from '../interfaces/ISubscriptionPlan';

@Injectable({
  providedIn: 'root',
})
export class SubscriptionPlanService extends BaseService<any> {
  private _catalogue: BehaviorSubject<any | null> = new BehaviorSubject(null);

  constructor(private http: HttpClient) {
    super(http, 'commons/subscription/ ');
  }

  loadSubscriptionPlan(): Observable<IResponse<ISubscriptionPlan>> {
    return this.http
      .get<IResponse<ISubscriptionPlan>>(
        `${environment.baseUrl}commons/subscription/load-suscription-plan`
      )
      .pipe();
  }
  initSubscription(offerId: string): Observable<IResponse<any>> {
    return this.http
      .put<IResponse<any>>(
        `${environment.baseUrl}shop/manage/init-subscription-shop/${offerId}`,
        {}
      )
      .pipe();
  }
}
