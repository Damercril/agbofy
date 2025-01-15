export interface IResponse<T> {
  errors?: any;
  data: T;
  statusMessage?: any;
  statusCode: number | null;
}
