import { Injectable, Injector } from '@angular/core';
import { Observable } from 'rxjs';
import { IResponse } from '../interfaces/iresponse';
import { AuthService } from './auth.service';

@Injectable({
  providedIn: 'root',
})
export class FacadeService {
  /**
   * inject service
   */

  private _auth: AuthService | undefined;

  constructor(private _injector: Injector) {}

  /**
   * End inject service
   */

  /*===================================*/
  // PROGRAMS
  /*===================================*/

  public get authentificationService(): AuthService {
    if (!this._auth) {
      this._auth = this._injector.get(AuthService);
    }
    return this._auth;
  }

  public loginAdmin(data: any): Observable<IResponse<any>> {
    return this.authentificationService.loginAdmin(data);
  }

  getProfileMarchant(): Observable<IResponse<any>> {
    return this.authentificationService.getMerchantProfile();
  }
}
