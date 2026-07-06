import 'package:hive/hive.dart';
part 'account_model.g.dart';

@HiveType(typeId: 0)
class AccountModel {
  @HiveField(0)
  String platforma;

  @HiveField(1)
  String? login;

  @HiveField(2)
  String? parol;

  @HiveField(3)
  String? telefon;

  @HiveField(4)
  String? email;

  @HiveField(5)
  String? izoh;

  AccountModel({
    required this.platforma,
    this.login,
    this.parol,
    this.telefon,
    this.email,
    this.izoh,
  });
}