import 'dart:convert';

class StatsShop {
  final int? deliveryMen;
  final int? totalArticles;
  final int? totalArticlesCategories;
  final List<GroupingByDate>? categoriesGroupingByDate;
  final List<GroupingByDate>? deliveryMenGroupingByDate;
  final int? totalDeliveriesInProgress;
  final int? totalOrders;
  final List<GroupingByDate>? articlesGroupingByDate;
  final List<GroupingByDate>? orderGroupingByDate;
  final int? totalDeliveredOrders;
  final int? totalCanceledOrders;

  StatsShop({
    this.deliveryMen,
    this.totalArticles,
    this.totalArticlesCategories,
    this.categoriesGroupingByDate,
    this.deliveryMenGroupingByDate,
    this.totalDeliveriesInProgress,
    this.totalOrders,
    this.articlesGroupingByDate,
    this.orderGroupingByDate,
    this.totalDeliveredOrders,
    this.totalCanceledOrders,
  });

  factory StatsShop.fromJson(String str) => StatsShop.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory StatsShop.fromMap(Map<String, dynamic> json) => StatsShop(
        deliveryMen: json["deliveryMen"],
        totalArticles: json["totalArticles"],
        totalArticlesCategories: json["totalArticlesCategories"],
        categoriesGroupingByDate: json["categoriesGroupingByDate"] == null
            ? []
            : List<GroupingByDate>.from(json["categoriesGroupingByDate"]!
                .map((x) => GroupingByDate.fromMap(x))),
        deliveryMenGroupingByDate: json["deliveryMenGroupingByDate"] == null
            ? []
            : List<GroupingByDate>.from(json["deliveryMenGroupingByDate"]!
                .map((x) => GroupingByDate.fromMap(x))),
        totalDeliveriesInProgress: json["totalDeliveriesInProgress"],
        totalOrders: json["totalOrders"],
        articlesGroupingByDate: json["articlesGroupingByDate"] == null
            ? []
            : List<GroupingByDate>.from(json["articlesGroupingByDate"]!
                .map((x) => GroupingByDate.fromMap(x))),
        orderGroupingByDate: json["orderGroupingByDate"] == null
            ? []
            : List<GroupingByDate>.from(json["orderGroupingByDate"]!
                .map((x) => GroupingByDate.fromMap(x))),
        totalDeliveredOrders: json["totalDeliveredOrders"],
        totalCanceledOrders: json["totalCanceledOrders"],
      );

  Map<String, dynamic> toMap() => {
        "deliveryMen": deliveryMen,
        "totalArticles": totalArticles,
        "totalArticlesCategories": totalArticlesCategories,
        "categoriesGroupingByDate": categoriesGroupingByDate == null
            ? []
            : List<dynamic>.from(
                categoriesGroupingByDate!.map((x) => x.toMap())),
        "deliveryMenGroupingByDate": deliveryMenGroupingByDate == null
            ? []
            : List<dynamic>.from(
                deliveryMenGroupingByDate!.map((x) => x.toMap())),
        "totalDeliveriesInProgress": totalDeliveriesInProgress,
        "totalOrders": totalOrders,
        "articlesGroupingByDate": articlesGroupingByDate == null
            ? []
            : List<dynamic>.from(articlesGroupingByDate!.map((x) => x.toMap())),
        "orderGroupingByDate": orderGroupingByDate == null
            ? []
            : List<dynamic>.from(orderGroupingByDate!.map((x) => x.toMap())),
        "totalDeliveredOrders": totalDeliveredOrders,
        "totalCanceledOrders": totalCanceledOrders,
      };
}

class GroupingByDate {
  final DateTime? date;
  final int? count;

  GroupingByDate({
    this.date,
    this.count,
  });

  factory GroupingByDate.fromJson(String str) =>
      GroupingByDate.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory GroupingByDate.fromMap(Map<String, dynamic> json) => GroupingByDate(
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        count: json["count"],
      );

  Map<String, dynamic> toMap() => {
        "date": date?.toIso8601String(),
        "count": count,
      };
}
