// To parse this JSON data, do
//
//     final editerpOutputModel = editerpOutputModelFromMap(jsonString);

import 'dart:convert';

List<EditerpOutputModel> editerpOutputModelFromMap(String str) =>
    List<EditerpOutputModel>.from(
        json.decode(str).map((X) => EditerpOutputModel.fromMap(X)));

String editerpOutputModelToMap(EditerpOutputModel data) =>
    json.encode(data.toMap());

class EditerpOutputModel {
  String? pseudo;
  String? email;
  int? telephone;

  EditerpOutputModel({
    this.pseudo,
    this.email,
    this.telephone,
  });

  factory EditerpOutputModel.fromMap(Map<String, dynamic> json) =>
      EditerpOutputModel(
        pseudo: json["pseudo"],
        email: json["email"],
        telephone: json["telephone"],
      );

  get langue => null;

  Map<String, dynamic> toMap() => {
        "pseudo": pseudo,
        "email": email,
        "telephone": telephone,
      };
}
