export interface IStatistique {
  deliveryMen: number;
  totalArticles: number;
  totalArticlesCategories: number;
  categoriesGroupingByDate: GroupingByDate[];
  deliveryMenGroupingByDate: GroupingByDate[];
  totalDeliveriesInProgress: number;
  totalOrders: number;
  articlesGroupingByDate: GroupingByDate[];
  orderGroupingByDate: GroupingByDate[];
  totalDeliveredOrders: number;
  totalCanceledOrders: number;
  totalArticlesSold: number;
}

export interface GroupingByDate {
  date: Date;
  count: number;
}
