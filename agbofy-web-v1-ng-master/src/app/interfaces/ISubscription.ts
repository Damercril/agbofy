export interface ISubscription {
  createdAt: Date;
  deleted: boolean;
  deletedAt: null;
  id: string;
  isActive: boolean;
  lastUpdated: null;
  start: Date;
  end: Date;
  price: Price;
  offerId: string;
  shopId: string;
  paymentId: null;
  lastPaymentsIds: null;
  featuresIds: any[];
  featuresQuotas: null;
  offer: null;
  shop: null;
  payment: null;
  features: null;
}

export interface Price {
  price: number;
  discount: number;
  currency: string;
}
