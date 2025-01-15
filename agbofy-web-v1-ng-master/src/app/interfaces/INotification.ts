import { IShop } from './IShop';
import { IOrder } from './iorder';

export interface INotification {
  createdAt: Date;
  deleted: boolean;
  deletedAt: null;
  id: string;
  isActive: boolean;
  lastUpdated: null;
  channel: string;
  event: string;
  title: string;
  details: string;
  senderId: string;
  shopId: string;
  senderPayload: SenderPayload;
  receiverId: string;
  receiverPayload: null;
  read: boolean;
  readAt: null;
  closed: null;
  validity: null;
  shop: IShop;
  senderCustomer: ErCustomer;
  senderShop: IShop;
  senderClient: ErClient;
  receiverCustomer: ErCustomer;
  receiverShop: IShop;
  receiverClient: ErClient;
}

export interface ErClient {
  createdAt: Date;
  deleted: boolean;
  deletedAt: null;
  id: null | string;
  isActive: boolean;
  lastUpdated: Date | null;
  firstName: null;
  lastName: null;
  avatar: null;
  gender: null;
  email: null;
  password: null | string;
  phone: null | string;
  anonymous: boolean | null;
  addressIds: string[] | null;
  shopsIds: string[] | null;
  addresses: null;
  shops: null;
}

export interface ErCustomer {
  createdAt: Date;
  deleted: boolean;
  deletedAt: null;
  id: null;
  isActive: boolean;
  lastUpdated: null;
  firstName: null;
  lastName: null;
  avatar: null;
  gender: null;
  externalAuthIdentifier: null;
  email: null;
  phone: null;
  emailVerified: boolean;
  emailVerifiedAt: null;
  pseudonyme: null;
  password: null;
  verificationState: null;
  lastAccountStateChangeDate: null;
  accountCreateWithRS: null;
  accountWithRS: null;
  lastAccountWithRSToken: null;
  lastAccountWithRSTokenDate: null;
}

export interface Error {
  text: null | string;
  surface: null | string;
}

export interface SenderPayload {
  order: IOrder;
}
