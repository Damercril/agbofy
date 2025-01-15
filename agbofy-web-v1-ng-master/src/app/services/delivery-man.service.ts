import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable, catchError, throwError, tap } from 'rxjs';
import { environment } from '../environments/environment';
import { IPaginate } from '../interfaces/ipaginate';
import { IResponse } from '../interfaces/iresponse';
import { MESSAGE } from '../utils/constantes';
import { BaseService } from './base.service';
import { IDeliveryManDeliveryStats } from '../interfaces/IDeliveryManOrdersStats';

@Injectable({
  providedIn: 'root',
})
export class DeliveryManService extends BaseService<any> {
  private _deliveryMan: BehaviorSubject<any | null>;

  constructor(private http: HttpClient) {
    super(http, 'shop/delivery-men');
    this._deliveryMan = new BehaviorSubject(null);
  }

  override getAll(
    page: number = 1,
    limit: number = 10,
    search: string = '',
    order: string = 'desc'
  ): Observable<IResponse<IPaginate<any>>> {
    return super.getAll(page, limit, search, order).pipe(
      catchError((err, caught) => {
        console.log(
          'Impossible de récupérer la liste des marques',
          MESSAGE.DATA_NOT_AVAILABLE
        );
        return throwError(err);
      })
    );
  }

  uploadIllustrator(data: any, id: string): Observable<IResponse<any>> {
    return this.http
      .post<IResponse<any>>(
        `${environment.baseUrl}shop/delivery-men/upload-illustrator/${id}`,
        data
      )
      .pipe();
  }

  override getAllTrash(
    page: number = 1,
    limit: number = 10,
    search: string = '',
    order: string = 'desc'
  ): Observable<IResponse<IPaginate<any>>> {
    return super.getAllTrash(page, limit, search, order).pipe(
      catchError((err, caught) => {
        console.log(
          'Impossible de récupérer la liste des marques',
          MESSAGE.DATA_NOT_AVAILABLE
        );
        return throwError(err);
      })
    );
  }

  override getOne(id: string): Observable<IResponse<any>> {
    return super.getOne(id).pipe(
      tap((response) => {
        this._deliveryMan.next(response.data);
      })
    );
  }

  get deliveryMan$(): Observable<any> {
    return this._deliveryMan.asObservable();
  }

  manageAccountStatus(mode: any, id: string): Observable<IResponse<any>> {
    return this.http
      .put<IResponse<any>>(
        `${environment.baseUrl}/deliveryman-accounts/${mode}/${id}`,
        {}
      )
      .pipe(
        tap((response) => {
          this._deliveryMan = response.data;
        })
      );
  }

  getStats(
    id: string,
    startDate: string = '',
    endDate: string = ''
  ): Observable<IResponse<any>> {
    return this.http
      .get<IResponse<any>>(
        `${environment.baseUrl}/deliveryman-accounts/statistics/${id}?startDate=${startDate}&endDate=${endDate}`
      )
      .pipe();
  }

  getOrdersShipmentStatus(
    id: string
  ): Observable<IResponse<IDeliveryManDeliveryStats>> {
    return this.http
      .get<IResponse<IDeliveryManDeliveryStats>>(
        `${environment.baseUrl}/shop/delivery-men/get-stats/${id}`
      )
      .pipe();
  }
}
