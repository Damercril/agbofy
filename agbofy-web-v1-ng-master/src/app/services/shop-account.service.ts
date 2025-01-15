import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { IResponse } from '../interfaces/iresponse';
import { BehaviorSubject, Observable, map, tap } from 'rxjs';
import { environment } from '../environments/environment';
import { API_RESPONSE_STATUS } from '../utils/enum';
import { UtilsService } from './utils.service';
import { IStatistique } from '../interfaces/istatistique';

@Injectable({
  providedIn: 'root',
})
export class ShopAccountService {
  _profile: BehaviorSubject<any | null> = new BehaviorSubject(null);
  _stats: BehaviorSubject<any | null> = new BehaviorSubject(null);

  constructor(private _http: HttpClient, private utils: UtilsService) {}

  create(data: any): Observable<IResponse<any>> {
    return this._http.post<IResponse<any>>(
      `${environment.baseUrl}shop/manage/create-shop`,
      data
    );
  }
  editOne(data: any, id: string): Observable<IResponse<any>> {
    return this._http.put<IResponse<any>>(
      `${environment.baseUrl}shop/manage/update-shop/${id}`,
      data
    );
  }

  get profile$(): Observable<any> {
    return this._profile.asObservable();
  }

  get stats$(): Observable<any> {
    return this._stats.asObservable();
  }

  getProfile() {
    return this._http
      .get<IResponse<any>>(`${environment.baseUrl}shop/manage/infos`)
      .pipe(
        map((response) => {
          if (response.statusCode !== 200) {
            this.utils.Disconnect();
            return;
          }

          this._profile.next(response.data);
        })
      );
  }
  getStats(): Observable<IResponse<IStatistique>> {
    return this._http
      .get<IResponse<IStatistique>>(
        `${environment.baseUrl}shop/manage/get-stats`
      )
      .pipe(
        tap((response) => {
          this._stats.next(response.data);
        })
      );
  }

  getNotifications(
    filter: string,
    limit: number = 10,
    order: string = '',
    orderType: string = '',
    page: number = 1
  ): Observable<IResponse<any>> {
    return this._http.get<IResponse<IStatistique>>(
      `${environment.baseUrl}shop/manage/notifications?page=${page}&filter=${filter}&limit=${limit}&order=${order}&orderType=${orderType}`
    );
  }

  disconnectShop(data: any): Observable<IResponse<any>> {
    return this._http
      .post<IResponse<any>>(
        `${environment.baseUrl}shop/manage/log-out-shop`,
        data
      )
      .pipe(
        map((res: IResponse<any>) => {
          if (
            res.statusCode === API_RESPONSE_STATUS.SUCCESS &&
            res.data !== null
          ) {
            this.utils.SetToken(res.data); //Token => le token actif
          }
          return res;
        })
      );
  }

  updateHours(id: string, data: any): Observable<IResponse<any>> {
    return this._http.put<IResponse<any>>(
      `${environment.baseUrl}shop/manage/update-hours-shop/${id}`,
      data
    );
  }

  delete(id: string): Observable<IResponse<any>> {
    return this._http.delete<IResponse<any>>(
      `${environment.baseUrl}admin/shops/${id}`,
      {}
    );
  }
}
