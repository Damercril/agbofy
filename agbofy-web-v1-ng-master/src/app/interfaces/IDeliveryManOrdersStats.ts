export interface IDeliveryManDeliveryStats {
  totalDeliveriesNews: number;
  totalDeliveriesInProgress: number;
  totalOrders: number;
  orderGroupingByDate: OrderGroupingByDate[];
  totalArticlesSold: number;
  totalDeliveredOrders: number;
  totalCanceledOrders: number;
}

export interface OrderGroupingByDate {
  date: Date;
  count: number;
}
