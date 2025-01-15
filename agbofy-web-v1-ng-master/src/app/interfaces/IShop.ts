import { IAddress } from './IAdress';
import { IDescription } from './IDescription';
import { ISplash } from './ISplash';
import { ISubscription } from './ISubscription';
import { ITheme } from './ITheme';
import { IBaseEntity } from './ibase-entity';

export interface IShop extends IBaseEntity {
  customerId: string;
  image: string | undefined;
  favicon: null;
  localDomain: string;
  domain: null;
  email: string;
  splash: ISplash;
  name: IDescription;
  description: IDescription;
  maintenance: null;
  active: null;
  delivery: null;
  addressId: string;
  currency: null;
  subscriptionIds: [];
  abuseIds: null;
  language: null;
  lightTheme: ITheme;
  darkTheme: ITheme;
  storeLinks: null;
  socialLinks: null;
  level: null;
  otherSalePlatform: null;
  category: null;
  usageType: null;
  address: IAddress;
  subscriptions: ISubscription[];
  hours: IOpenTimes[];
  noteAndComments: null;
  abuses: null;
}

interface IOpenTimes {
  day: number;
  open: null;
  close: null;
}
