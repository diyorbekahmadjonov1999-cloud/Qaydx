// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AccountModelAdapter extends TypeAdapter<AccountModel> {
  @override
  final int typeId = 0;

  @override
  AccountModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AccountModel(
      platforma: fields[0] as String,
      login: fields[1] as String?,
      parol: fields[2] as String?,
      telefon: fields[3] as String?,
      email: fields[4] as String?,
      izoh: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, AccountModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.platforma)
      ..writeByte(1)
      ..write(obj.login)
      ..writeByte(2)
      ..write(obj.parol)
      ..writeByte(3)
      ..write(obj.telefon)
      ..writeByte(4)
      ..write(obj.email)
      ..writeByte(5)
      ..write(obj.izoh);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
