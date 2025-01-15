import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable, catchError, throwError, tap } from 'rxjs';
import { environment } from '../environments/environment';
import { IPaginate } from '../interfaces/ipaginate';
import { IResponse } from '../interfaces/iresponse';
import { MESSAGE } from '../utils/constantes';
import { BaseService } from './base.service';

@Injectable({
  providedIn: 'root',
})
export class OrderService extends BaseService<any> {
  private _order: BehaviorSubject<any | null>;
  private _orders: BehaviorSubject<any | null> = new BehaviorSubject(null);

  constructor(private http: HttpClient) {
    super(http, 'shop/orders');
    this._order = new BehaviorSubject(null);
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
          'Impossible de récupérer la liste des commandes',
          MESSAGE.DATA_NOT_AVAILABLE
        );
        return throwError(err);
      })
    );
  }

  changeStatus(data: any, id: string): Observable<IResponse<any>> {
    return this.http
      .put<IResponse<any>>(
        `${environment.baseUrl}shop/orders/change-status/${id}`,
        data
      )
      .pipe();
  }

  assignToDeliveryMan(data: any, id: string): Observable<IResponse<any>> {
    return this.http
      .put<IResponse<any>>(
        `${environment.baseUrl}shop/orders/assign-to-deliveryman/${id}`,
        data
      )
      .pipe();
  }
  uploadIllustrator(data: any, id: string): Observable<IResponse<any>> {
    return this.http
      .post<IResponse<any>>(
        `${environment.baseUrl}/shop/orders/upload-illustrator/${id}`,
        data
      )
      .pipe();
  }

  override getOne(id: string): Observable<IResponse<any>> {
    return super.getOne(id).pipe(
      tap((response) => {
        this._order.next(response.data);
      })
    );
  }

  get order$(): Observable<any> {
    return this._order.asObservable();
  }
  get orders$(): Observable<any> {
    return this._orders.asObservable();
  }

  getAllFiltered(
    page: number = 1,
    limit: number = 10,
    search: string = '',
    order: string = 'desc',
    categoryId: string = '',
    startDate: string = '',
    endDate: string = '',
    status: string = 'CREATED',
    deliveryManId: string = ''
  ): Observable<IResponse<IPaginate<any>>> {
    return this.http
      .get<IResponse<IPaginate<any>>>(
        `${environment.baseUrl}shop/orders/filter?page=${page}&limit=${limit}&filter=${search}&categoryId=${categoryId}&order=${order}&orderType=createdAt&startDate=${startDate}&endDate=${endDate}&status=${status}&deliveryManId=${deliveryManId}`
      )
      .pipe(
        tap((response) => {
          this._orders.next(response.data);
        })
      );
  }
}
