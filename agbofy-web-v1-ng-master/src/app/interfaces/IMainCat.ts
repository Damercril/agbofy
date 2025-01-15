import { IDescription } from './IDescription';
import { IBaseEntity } from './ibase-entity';

export interface IMainCategory extends IBaseEntity {
  shopId: string;
  name: IDescription;
  description: IDescription;
  parentId: null;
  image: string;
  parent: null;
}
