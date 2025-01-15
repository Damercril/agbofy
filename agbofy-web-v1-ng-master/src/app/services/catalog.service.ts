import { HttpClient } from '@angular/common/http';
import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable, catchError, throwError, tap } from 'rxjs';
import { environment } from '../environments/environment';
import { IPaginate } from '../interfaces/ipaginate';
import { IResponse } from '../interfaces/iresponse';
import { MESSAGE } from '../utils/constantes';
import { BaseService } from './base.service';
import { ICatalog } from '../interfaces/icatalog';

@Injectable({
  providedIn: 'root',
})
export class CatalogService extends BaseService<any> {
  private _catalogue: BehaviorSubject<any | null> = new BehaviorSubject(null);
  private _catalogues: BehaviorSubject<any> = new BehaviorSubject([]);

  constructor(private http: HttpClient) {
    super(http, 'shop/articles');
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
          'Impossible de récupérer la liste des articles',
          MESSAGE.DATA_NOT_AVAILABLE
        );
        return throwError(err);
      })
    );
  }

  get AllFiltered$() {
    return this._catalogues.asObservable();
  }

  getAllFiltered(
    page: number = 1,
    limit: number = 10,
    search: string = '',
    order: string = 'desc',
    categoryId: string = '',
    maxAmount: number | string = '',
    minAmount: number | string = ''
  ): Observable<IResponse<IPaginate<ICatalog>>> {
    return this.http
      .get<IResponse<IPaginate<ICatalog>>>(
        `${environment.baseUrl}shop/articles/filter?page=${page}&limit=${limit}&filter=${search}&categoryId=${categoryId}&order=${order}&orderType=createdAt`
      )
      .pipe(
        tap((response) => {
          this._catalogues.next(response.data);
        })
      );
  }

  override getOne(id: string): Observable<IResponse<any>> {
    return super.getOne(id).pipe(
      tap((response) => {
        this._catalogue.next(response.data);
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

  get catalog$(): Observable<any> {
    return this._catalogue.asObservable();
  }
}
