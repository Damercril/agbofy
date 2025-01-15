class UpdateStatusOrderParams {
  final String orderId;
  final String status;
  String? deliveryDate;
  int? deliveryFee;
  String? reason;

  UpdateStatusOrderParams(
      {required this.orderId,
      required this.status,
      this.deliveryFee,
      this.reason,
      this.deliveryDate});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {"status": status};
    if (deliveryDate != null) {
      data["deliveryDate"] = deliveryDate;
    }

    if (deliveryFee != 0) {
      data["deliveryFee"] = deliveryFee;
    }
    if (reason != 0) {
      data["reason"] = reason;
    }
    return data;
  }
}
