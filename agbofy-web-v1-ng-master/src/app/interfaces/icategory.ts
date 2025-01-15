import { IDescription } from './IDescription';
import { IBaseEntity } from './ibase-entity';

export interface ICategory extends IBaseEntity {
  shopId: string;
  name: IDescription;
  description: IDescription;
  parentId: null;
  image: null | string;
  parent: null;
}
