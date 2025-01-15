import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';
import { IResponse } from '../interfaces/iresponse';
import { environment } from '../environments/environment';
import { BaseService } from './base.service';
import { IPaginate } from '../interfaces/ipaginate';

@Injectable({
  providedIn: 'root',
})
export class MerchantShopService extends BaseService<any> {
  constructor(private http: HttpClient) {
    super(http, 'stations');
  }

  activeOneShop(id: string, data: any): Observable<IResponse<any>> {
    return this.http
      .put<IResponse<any>>(
        `${environment.baseUrl}/shop/manage/select-shop/${id}`,
        data
      )
      .pipe();
  }

  updatePassword(data: any): Observable<IResponse<any>> {
    return this.http
      .put<IResponse<any>>(
        `${environment.baseUrl}/shop/manage/define-new-password`,
        data
      )
      .pipe();
  }

  getShopList(): Observable<IResponse<IPaginate<any>>> {
    return this.http.get<IResponse<IPaginate<any>>>(
      `${environment.baseUrl}/shop/manage/shops`
    );
  }
}
