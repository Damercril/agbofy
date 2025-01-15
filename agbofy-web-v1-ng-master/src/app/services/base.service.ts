import { HttpClient } from '@angular/common/http';
import { Inject, Injectable } from '@angular/core';
import { BehaviorSubject, Observable, map } from 'rxjs';
import { environment } from '../environments/environment';
import { IResponse } from '../interfaces/iresponse';
import { API_RESPONSE_STATUS } from '../utils/enum';
import { IPaginate } from '../interfaces/ipaginate';
import { IDropdown } from '../interfaces/idropdown';

@Injectable({
  providedIn: 'root',
})
export class BaseService<T extends any> {
  private _dropdown$: BehaviorSubject<IDropdown[]> = new BehaviorSubject<
    IDropdown[]
  >([]);
  private _allData$: BehaviorSubject<IPaginate<T>> = new BehaviorSubject<
    IPaginate<T>
  >({
    items: [],
    page: 0,
    pageSize: 0,
    total: 0,
  });
  private _allDataTrash$: BehaviorSubject<IPaginate<T>> = new BehaviorSubject<
    IPaginate<T>
  >({
    items: [],
    page: 0,
    pageSize: 0,
    total: 0,
  });
  private _allDataEdited$: BehaviorSubject<IPaginate<T>> = new BehaviorSubject<
    IPaginate<T>
  >({
    items: [],
    page: 0,
    pageSize: 0,
    total: 0,
  });
  private _getOne$: BehaviorSubject<T | null> = new BehaviorSubject<T | null>(
    null
  );

  constructor(
    private _http: HttpClient,
    @Inject(String) private _uri: string
  ) {}

  // @ts-ignore
  get allData$(): Observable<IPaginate<T>> {
    return this._allData$.asObservable();
  }

  set allData$(value: IPaginate<T>) {
    console.log('value.data', value);
    this._allData$.next(value);
  }
  // @ts-ignore
  get allDataTrash$(): Observable<IPaginate<T>> {
    return this._allDataTrash$.asObservable();
  }
  set allDataTrash$(value: IPaginate<T>) {
    this._allDataTrash$.next(value);
  }
  // @ts-ignore
  get allDataEdited$(): Observable<IPaginate<T>> {
    return this._allDataEdited$.asObservable();
  }
  set allDataEdited$(value: IPaginate<T>) {
    this._allDataEdited$.next(value);
  }

  // @ts-ignore
  get getOne$(): Observable<T | null> {
    return this._getOne$.asObservable();
  }

  set getOne$(value: T) {
    this._getOne$.next(value);
  }

  // @ts-ignore
  get dropdown$(): Observable<IDropdown[]> {
    return this._dropdown$.asObservable();
  }

  set dropdown$(value: IDropdown[]) {
    this._dropdown$.next(value);
  }

  /**
   *
   * @param data
   */
  public create(data: any): Observable<IResponse<any>> {
    return this._http.post<IResponse<any>>(
      `${environment.baseUrl}${this._uri}/new`,
      data
    );
  }

  /**
   * Avoir la liste de tous les éléments pour un dropdown
   */
  public dropDown(
    filter: string = '',
    limit: number = 1000000,
    page: number = 1
  ): Observable<IResponse<IDropdown[]>> {
    return this._http
      .get<IResponse<IDropdown[]>>(
        `${environment.baseUrl}/${this._uri}/drop-down?q=${filter}&page=${page}&limit=${limit}`
      )
      .pipe(
        map((value) => {
          if (value.statusCode === API_RESPONSE_STATUS.SUCCESS && value.data) {
          } else {
          }
          return value;
        })
      );
  }

  /**
   * Modifié une donnée
   *
   * @param elementId
   * @param data
   */
  public editOne(
    elementId: string | number,
    data: any
  ): Observable<IResponse<T>> {
    return this._http.put<IResponse<T>>(
      `${environment.baseUrl}/${this._uri}/edit/${elementId}`,
      data
    );
  }

  public toggleRecordStatus(
    elementId: string | number,
    mode: any
  ): Observable<IResponse<T>> {
    return this._http.put<IResponse<T>>(
      `${environment.baseUrl}/${this._uri}/${mode}/${elementId}`,
      {}
    );
  }

  /**
   * Supprimé une donnée de la base de donné
   *
   * @returns {Observable<<T>>}
   * @param elementId
   */
  public deleteOne(elementId: string | number): Observable<IResponse<T>> {
    return this._http.delete<IResponse<T>>(
      `${environment.baseUrl}/${this._uri}/${elementId}`
    );
  }
  public softDeleteOne(elementId: string | number): Observable<IResponse<T>> {
    return this._http.delete<IResponse<T>>(
      `${environment.baseUrl}/${this._uri}/soft/${elementId}`
    );
  }

  /**
   * Changé le statut d'une donnée
   *
   * @param elementId
   * @param status
   */
  public toggleStatus(
    elementId: string | number,
    status: any
  ): Observable<IResponse<T>> {
    return this._http.put<IResponse<T>>(
      `${environment.baseUrl}/${this._uri}/toggle/${elementId}/${status}`,
      null
    );
  }

  /**
   * get image of one data
   * @param publicId
   */
  public getRessource(publicId: string): Observable<Object> {
    return this._http.get(
      `${environment.baseUrl}/commons/resource/${publicId}`
    );
  }

  /**
   * Récupérer un élément par son id
   *
   * @returns {Observable<<T>>}
   * @param elementId
   */
  protected getOne(elementId: string | number): Observable<IResponse<T>> {
    return this._http
      .get<IResponse<T>>(`${environment.baseUrl}${this._uri}/one/${elementId}`)
      .pipe(
        map((value: IResponse<T>) => {
          if (value.statusCode === API_RESPONSE_STATUS.SUCCESS && value.data) {
            this.getOne$ = value.data;
          }
          return value;
        })
      );
  }

  /**
   * La liste de tous les éléments
   *
   * @param {number} page
   * @param {number} limit
   * @param search
   * @param order
   * @returns {Observable<<IPaginate<T>>>}
   */

  protected getAll(
    page: number = 1,
    limit: number = 100,
    search: string = '',
    order: string = ''
  ): Observable<IResponse<IPaginate<any>>> {
    return this._http
      .get<IResponse<IPaginate<T>>>(
        `${environment.baseUrl}${this._uri}/all?page=${page}&limit=${limit}&filter=${search}&orderBy=createdAt&orderType=${order}`
      )
      .pipe(
        map((value: IResponse<IPaginate<T>>) => {
          if (
            value.statusCode === API_RESPONSE_STATUS.SUCCESS ||
            (value.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 &&
              value.data.items)
          ) {
            this.allData$ = value.data;
          } else {
          }
          return value;
        })
      );
  }

  /**
   * Liste de tous les éléments supprimés
   * @param page
   * @param limit
   * @param order
   * @param search
   */

  protected getAllTrash(
    page: number = 1,
    limit: number = 100,
    search: string = '',
    order: string = 'desc'
  ): Observable<IResponse<IPaginate<any>>> {
    return this._http
      .get<IResponse<IPaginate<T>>>(
        `${environment.baseUrl}/${this._uri}/trash/all?page=${page}&limit=${limit}&filter=${search}&orderBy=createdAt&orderType=${order}`
      )
      .pipe(
        map((value: IResponse<IPaginate<T>>) => {
          if (
            (value.statusCode === API_RESPONSE_STATUS.SUCCESS && value.data) ||
            (value.statusCode === API_RESPONSE_STATUS.SUCCESS_2000 &&
              value.data)
          ) {
            this.allDataTrash$ = value.data;
          } else {
          }
          return value;
        })
      );
  }
}
