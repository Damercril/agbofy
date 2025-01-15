import { IAddress } from './IAdress';
import { IShop } from './IShop';
import { IBaseEntity } from './ibase-entity';

export interface IDeliveryMan extends IBaseEntity {
  firstName: string | null;
  lastName: string;
  avatar: string | null;
  gender: string;
  email: string | null;
  password: null;
  phone: string;
  shopId: string;
  online: boolean;
  addressId: string;
  identities: string[];
  shop: IShop;
  address: IAddress;
  public: null;
}
