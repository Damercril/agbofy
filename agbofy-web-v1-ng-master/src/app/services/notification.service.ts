import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable, tap } from 'rxjs';
import { environment } from '../environments/environment';
import { ICatalog } from '../interfaces/icatalog';
import { IPaginate } from '../interfaces/ipaginate';
import { IResponse } from '../interfaces/iresponse';
import { BaseService } from './base.service';
import { INotification } from '../interfaces/INotification';

@Injectable({
  providedIn: 'root',
})
export class NotificationService extends BaseService<any> {
  private _notification: BehaviorSubject<any | null> = new BehaviorSubject(
    null
  );
  private _notifications: BehaviorSubject<any | null> = new BehaviorSubject([]);

  constructor(private http: HttpClient) {
    super(http, 'shop/manage/notifications');
  }

  override getAll(
    page: number = 1,
    limit: number = 10,
    search: string = '',
    order: string = 'desc'
  ): Observable<IResponse<IPaginate<INotification>>> {
    return this.http
      .get<IResponse<IPaginate<any>>>(
        `${environment.baseUrl}shop/manage/notifications?filter=${search}`
      )
      .pipe(
        tap((response) => {
          this._notifications.next(response.data);
        })
      );
  }

  override getOne(id: string): Observable<IResponse<any>> {
    return super.getOne(id).pipe(
      tap((response) => {
        this._notification.next(response.data);
      })
    );
  }

  uploadIllustrator(data: any, id: string): Observable<IResponse<any>> {
    return this.http
      .post<IResponse<any>>(
        `${environment.baseUrl}shop/articles/upload-multiple-illustrator/${id}`,
        data
      )
      .pipe();
  }

  get notification$(): Observable<any> {
    return this._notification.asObservable();
  }
}
