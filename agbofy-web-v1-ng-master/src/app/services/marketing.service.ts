import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { Observable } from 'rxjs';
import { IResponse } from '../interfaces/iresponse';
import { environment } from '../environments/environment';

@Injectable({
  providedIn: 'root',
})
export class MarketingService {
  constructor(private _http: HttpClient) {}

  sendMarketingMessage(data: any): Observable<IResponse<any>> {
    return this._http.put<IResponse<any>>(
      `${environment.baseUrl}customer/communication/send-push`,
      data
    );
  }

  publishMyApp(data: any) {
    return this._http.post<IResponse<any>>(
      `${environment.baseUrl}shop/manage/publish-app`,
      data
    );
  }
}
