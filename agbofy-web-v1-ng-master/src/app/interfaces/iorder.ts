import { IClient } from './IClient';
import { IPosition } from './IPosition';
import { IShop } from './IShop';
import { ICatalog } from './icatalog';
import { IDeliveryMan } from './idelivery-man';

export interface IOrder {
  createdAt: Date;
  deleted: boolean;
  deletedAt: null;
  id: string;
  isActive: boolean;
  lastUpdated: null;
  shopId: string;
  couponCode: null;
  paymentMethode: null | string;
  name: Address;
  telephone: string;
  localityId: null;
  address: Address;
  cityName: Address;
  buildingName: null;
  entry: null;
  appartement: null;
  position: IPosition;
  note: null;
  deliveryManId: null;
  paymentId: null;
  clientId: string;
  deliveryManPosition: null;
  pickupPosition: null;
  dropPosition: null;
  otp: null;
  status: string | null;
  statusStatesIds: null;
  articleCartIds: string[];
  kindUUID: string;
  kindId: null;
  deliveryFee: null;
  locality: null;
  deliveryMan: IDeliveryMan;
  client: IClient;
  shop: IShop;
  payment: null;
  statusStates: null;
  articlesCartList: IArticleCart[];
}

export interface Address {
  fr: null | string;
}

export interface IArticleCart {
  id: string;
  isActive: boolean;
  lastUpdated: null;
  articleId: string;
  quantity: number;
  price: number;
  totalPrice: number;
  articleName: null | any;
  articleImage: string[];
}
