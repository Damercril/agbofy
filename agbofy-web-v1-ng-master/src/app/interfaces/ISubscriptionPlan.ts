import { IDescription } from './IDescription';

export interface ISubscriptionPlan {
  offers: IOffer[];
  features: IFeature[];
  offerTypes: IFeature[];
}

export interface IFeature {
  createdAt: Date;
  deleted: boolean;
  deletedAt: null;
  id: string;
  isActive: boolean;
  lastUpdated: null;
  code: string;
  name: IDescription;
  description: IDescription;
}

export interface IOffer {
  createdAt: Date;
  deleted: boolean;
  deletedAt: null;
  id: string;
  isActive: boolean;
  lastUpdated: Date;
  code: string;
  typeId: string;
  image: string;
  name: IDescription;
  description: IDescription;
  featuresQuota: null;
  featuresIds: null[];
  applyOnExistingSubscriptions: boolean;
  durationInDays: number;
  price: Price;
  start: null;
  end: null;
  features: any[];
  type: IFeature;
  public: null;
}

export interface Price {
  price: number;
  discount: number;
  currency: string;
}
