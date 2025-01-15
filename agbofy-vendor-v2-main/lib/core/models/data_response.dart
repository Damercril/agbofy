class DataResponse<T> {
  T? data;
  int? statusCode;
  String? statusMessage;

  DataResponse({this.data, this.statusMessage, this.statusCode});

  factory DataResponse.fromJson(Map<String, dynamic> json) {
    return DataResponse(
        statusMessage: json["statusMessage"],
        statusCode: json["statusCode"],
        data: json.containsKey("data") ? dataFromJson(json['data'], T) : null);
  }

  static DataResponse<dynamic> withError(dynamic error) {
    return DataResponse(
      statusCode: 500,
      statusMessage: error ?? "Une erreur est survenue",
      data: error,
    );
  }

  static dataFromJson(json, Type t) {
    /*if (t.toString() == "IUser") {
      return IUser.fromMap(json);
    } */
    return json;
  }

  bool get hasErrorStatusCode => statusCode != 200 && statusCode != 2000;


  bool get hasOk => !hasErrorStatusCode && data != null && data != "";
}
