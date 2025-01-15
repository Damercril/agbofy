
import 'package:hive/hive.dart';
import 'dart:convert';

@HiveType(typeId: 3)
class DataRepresentation {
  @HiveField(1)
  final bool? isActive;
  @HiveField(2)
  final bool? deleted;
  @HiveField(3)
  final dynamic lastUpdated;
  @HiveField(4)
  final dynamic deletedAt;
  @HiveField(5)
  final String? firstName;
  @HiveField(6)
  final dynamic lastName;
  @HiveField(7)
  final dynamic avatar;
  @HiveField(8)
  final dynamic gender;
  @HiveField(9)
  final dynamic externalAuthIdentifier;
  @HiveField(10)
  final String? email;
  @HiveField(11)
  final String? phone;
  @HiveField(12)
  final bool? emailVerified;
  @HiveField(13)
  final dynamic emailVerifiedAt;
  @HiveField(14)
  final dynamic pseudonyme;
  @HiveField(15)
  final dynamic password;
  @HiveField(16)
  final dynamic lastPassword;
  @HiveField(17)
  final dynamic lastPasswordDate;
  @HiveField(18)
  final String? verificationState;
  @HiveField(19)
  final dynamic lastAccountStateChangeDate;
  @HiveField(20)
  final dynamic accountCreateWithRs;
  @HiveField(21)
  final dynamic accountWithRs;
  @HiveField(22)
  final dynamic lastAccountWithRsToken;
  @HiveField(23)
  final dynamic lastAccountWithRsTokenDate;

  DataRepresentation({
    this.isActive,
    this.deleted,
    this.lastUpdated,
    this.deletedAt,
    this.firstName,
    this.lastName,
    this.avatar,
    this.gender,
    this.externalAuthIdentifier,
    this.email,
    this.phone,
    this.emailVerified,
    this.emailVerifiedAt,
    this.pseudonyme,
    this.password,
    this.lastPassword,
    this.lastPasswordDate,
    this.verificationState,
    this.lastAccountStateChangeDate,
    this.accountCreateWithRs,
    this.accountWithRs,
    this.lastAccountWithRsToken,
    this.lastAccountWithRsTokenDate,
  });

  factory DataRepresentation.fromJson(String str) => DataRepresentation.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory DataRepresentation.fromMap(Map<String, dynamic> json) => DataRepresentation(
    isActive: json["isActive"],
    deleted: json["deleted"],
    lastUpdated: json["lastUpdated"],
    deletedAt: json["deletedAt"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    avatar: json["avatar"],
    gender: json["gender"],
    externalAuthIdentifier: json["externalAuthIdentifier"],
    email: json["email"],
    phone: json["phone"],
    emailVerified: json["emailVerified"],
    emailVerifiedAt: json["emailVerifiedAt"],
    pseudonyme: json["pseudonyme"],
    password: json["password"],
    lastPassword: json["lastPassword"],
    lastPasswordDate: json["lastPasswordDate"],
    verificationState: json["verificationState"],
    lastAccountStateChangeDate: json["lastAccountStateChangeDate"],
    accountCreateWithRs: json["accountCreateWithRS"],
    accountWithRs: json["accountWithRS"],
    lastAccountWithRsToken: json["lastAccountWithRSToken"],
    lastAccountWithRsTokenDate: json["lastAccountWithRSTokenDate"],
  );

  Map<String, dynamic> toMap() => {
    "isActive": isActive,
    "deleted": deleted,
    "lastUpdated": lastUpdated,
    "deletedAt": deletedAt,
    "firstName": firstName,
    "lastName": lastName,
    "avatar": avatar,
    "gender": gender,
    "externalAuthIdentifier": externalAuthIdentifier,
    "email": email,
    "phone": phone,
    "emailVerified": emailVerified,
    "emailVerifiedAt": emailVerifiedAt,
    "pseudonyme": pseudonyme,
    "password": password,
    "lastPassword": lastPassword,
    "lastPasswordDate": lastPasswordDate,
    "verificationState": verificationState,
    "lastAccountStateChangeDate": lastAccountStateChangeDate,
    "accountCreateWithRS": accountCreateWithRs,
    "accountWithRS": accountWithRs,
    "lastAccountWithRSToken": lastAccountWithRsToken,
    "lastAccountWithRSTokenDate": lastAccountWithRsTokenDate,
  };
}
