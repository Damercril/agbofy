export interface IPaginate<T> {
  items: Array<T>;
  page: number;
  pageSize: number;
  total: number;
  length?: number;
  errors?: any;
}
