import { IShop } from './IShop';
import { IUser } from './IUser';

export interface IMerchand {
  user: IUser;
  shops: IShop[];
}
