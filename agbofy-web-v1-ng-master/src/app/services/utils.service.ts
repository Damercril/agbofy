import { Injectable } from '@angular/core';
import { routeMap } from '../utils/routeMap';
import { Router } from '@angular/router';
import { BehaviorSubject } from 'rxjs';
import { LOCAL_STORAGE_KEY } from '../utils/constantes';
import { Decrypt, Encrypt } from '../utils/encode';
import { merchantRouteMap } from '../utils/merchantRouteMap';
import { NzModalService } from 'ng-zorro-antd/modal';

@Injectable({
  providedIn: 'root',
})
export class UtilsService {
  /**
   * Account Object
   * @private
   */
  private _compteData$: BehaviorSubject<any> = new BehaviorSubject(null);

  /**************************
   * AUTHENTICATION SECTION *
   **************************/
  /**
   * Token value
   * @private
   */
  private _token: string | null = null;
  /**
   * Page Title
   * @private
   */
  private _pageTitle$: BehaviorSubject<string> = new BehaviorSubject('Accueil');

  constructor(private router: Router, private nzModalService: NzModalService) {}

  public get compteData$(): BehaviorSubject<any | null> {
    return this._compteData$;
  }

  public set compteData$(value: any) {
    this._compteData$.next(value);
  }

  get token(): string | null {
    return this._token;
  }

  set token(value: string | null) {
    this._token = value;
  }

  public get pageTitle$(): BehaviorSubject<string> {
    return this._pageTitle$;
  }

  public set pageTitle$(value: any) {
    this._pageTitle$.next(value);
  }

  /**
   * Get Token
   * @constructor
   */
  public GetToken(): string | null {
    return Decrypt(localStorage.getItem(LOCAL_STORAGE_KEY.TOKEN));
  }

  /**
   * Set Token
   * @param token
   * @constructor
   */
  public SetToken(token: string): void {
    if (this.GetToken() !== null && this.GetToken() !== token) {
      this.SetOldToken(this.GetToken()!);
    }
    localStorage.setItem(LOCAL_STORAGE_KEY.TOKEN, Encrypt(token));
  }

  SetOldToken(token: string) {
    localStorage.setItem(LOCAL_STORAGE_KEY.USER_TOKEN, Encrypt(token));
  }

  /**
   * Set Token
   * @param token
   * @constructor
   */
  public SetUserToken(token: string): void {
    localStorage.setItem(LOCAL_STORAGE_KEY.USER_TOKEN, Encrypt(token));
  }
  /**
   * Set Token
   * @param token
   * @constructor
   */
  public SetShopToken(token: string): void {
    localStorage.setItem(LOCAL_STORAGE_KEY.SHOP_TOKEN, Encrypt(token));
  }

  /**
   * Remove token
   * @constructor
   */
  public RemoveToken(): void {
    localStorage.removeItem(LOCAL_STORAGE_KEY.TOKEN);
    localStorage.removeItem(LOCAL_STORAGE_KEY.USER_TOKEN);
  }
  public RemoveOldToken(): void {
    localStorage.removeItem(LOCAL_STORAGE_KEY.USER_TOKEN);
  }

  public getOldToken() {
    return localStorage.getItem(LOCAL_STORAGE_KEY.USER_TOKEN);
  }

  /**
   * Remove token
   * @constructor
   */
  public RemoveAccountsToken(): void {
    localStorage.removeItem(LOCAL_STORAGE_KEY.TOKEN);
    localStorage.removeItem(LOCAL_STORAGE_KEY.SHOP_TOKEN);
  }

  /**************
   * PAGE TITLE *
   **************/

  /**
   * Disconnect an user
   * @constructor
   */
  public Disconnect(): void {
    this.RemoveToken();
    this.RemoveAccountsToken();
    this.token = null;
    //    this.router.navigate([routeMap.auth.login]);
  }

  /**
   * Disconnect a user with confirmation
   * @constructor
   */
  public LogOut(): void {
    this.nzModalService.confirm({
      nzTitle: 'Confirmez-vous la déconnexion ?',
      nzContent: `<span>Souhaitez vous vraiment vous déconnecter ?</span>
                  <em>Cliquez sur annuler pour interrompre la déconnexion</em>`,
      nzOnOk: () => {
        this.Disconnect();
        this.router.navigate([merchantRouteMap.auth.login]).then(() => {});
      },
      nzOkDanger: true,
      nzOkText: `Se déconnecter`,
    });
  }

  ForceLogout() {
    this.Disconnect();
    this.router.navigate([merchantRouteMap.auth.login]);
  }

  public hasToken() {
    return this.GetToken() !== null;
  }
}
