import { Injectable } from '@angular/core';
import { IResponse } from '../interfaces/iresponse';
import { HttpClient } from '@angular/common/http';
import { BehaviorSubject, Observable, catchError, throwError, tap } from 'rxjs';
import { IPaginate } from '../interfaces/ipaginate';
import { MESSAGE } from '../utils/constantes';
import { BaseService } from './base.service';
import { environment } from '../environments/environment';

@Injectable({
  providedIn: 'root',
})
export class CategorieService extends BaseService<any> {
  private _categorie: BehaviorSubject<any | null> = new BehaviorSubject(null);

  constructor(private http: HttpClient) {
    super(http, 'shop/categories');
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
          'Impossible de récupérer la liste des catégories',
          MESSAGE.DATA_NOT_AVAILABLE
        );
        return throwError(err);
      })
    );
  }

  override getOne(id: string): Observable<IResponse<any>> {
    return super.getOne(id).pipe(
      tap((response) => {
        this._categorie.next(response.data);
      })
    );
  }

  uploadIllustrator(data: any, id: string): Observable<IResponse<any>> {
    return this.http
      .post<IResponse<any>>(
        `${environment.baseUrl}/shop/categories/upload-illustrator/${id}`,
        data
      )
      .pipe();
  }

  get categorie$(): Observable<any> {
    return this._categorie.asObservable();
  }
}
