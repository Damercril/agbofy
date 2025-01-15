import { IDescription } from './IDescription';
import { IMainCategory } from './IMainCat';
import { IShop } from './IShop';
import { IBaseEntity } from './ibase-entity';

export interface ICatalog extends IBaseEntity {
  shopId: string;
  quantity: number | null;
  price: number | null;
  name: IDescription;
  description: IDescription;
  kindsIds: null;
  stockIds: null;
  notesAndCommentsIds: null;
  abusesIds: null;
  images: string[];
  mainCategoryId: string;
  otherCategoryIds: any[];
  shop: IShop;
  mainCategory: IMainCategory;
  otherCategories: any[];
  kinds: null;
  stock: null;
  notesAndComments: null;
  abuses: null;
}
