import { Injectable } from '@angular/core';
import { IResponse } from '../interfaces/iresponse';
import { HttpClient } from '@angular/common/http';
import { Observable, map } from 'rxjs';
import { API_RESPONSE_STATUS } from '../utils/enum';
import { UtilsService } from './utils.service';
import { environment } from '../environments/environment';
import { IMerchand } from '../interfaces/IMerchand';

@Injectable({
  providedIn: 'root',
})
export class AuthService {
  constructor(private http: HttpClient, private utils: UtilsService) {}

  loginAdmin(data: any): Observable<IResponse<any>> {
    this.utils.RemoveToken();

    return this.http
      .post<IResponse<any>>(
        `${environment.baseUrl}customer/security/auth`,
        data
      )
      .pipe(
        map((res: IResponse<any>) => {
          if (
            res.statusCode === API_RESPONSE_STATUS.SUCCESS &&
            res.data !== null
          ) {
            this.utils.SetToken(res.data); //Token => le token actif
            //this.utils.SetUserToken(res.data); //USER_TOKE? => le token de l'utilisateur
          }
          return res;
        })
      );
  }

  public getMerchantProfile(): Observable<IResponse<IMerchand>> {
    return this.http.get<IResponse<IMerchand>>(
      `${environment.baseUrl}shop/manage/profile`
    );
  }

  public requestChange(data: any): Observable<IResponse<any>> {
    return this.http.post<IResponse<any>>(
      `${environment.baseUrl}customer/security/request-change-password`,
      data
    );
  }

  public submitChangePassword(data: any): Observable<IResponse<any>> {
    return this.http.post<IResponse<any>>(
      `${environment.baseUrl}customer/security/change-password`,
      data
    );
  }

  public registerMerchand(data: any): Observable<IResponse<any>> {
    return this.http.post<IResponse<any>>(
      `${environment.baseUrl}shop/customer/customer-registration`,
      data
    );
  }
}
