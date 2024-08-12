// To parse this JSON data, do
//
//     final editerpOutputModel = editerpOutputModelFromMap(jsonString);

import 'dart:convert';

List <EditerpOutputModel> editerpOutputModelFromMap(String str) => List<EditerpOutputModel>.from(json.decode(str).map((X)=> EditerpOutputModel.fromMap(X)));

String editerpOutputModelToMap(EditerpOutputModel data) => json.encode(data.toMap());

class EditerpOutputModel {
    int id;
    String nom;
    String prenoms;
    String email;
    int telephone;

    EditerpOutputModel( {
        required this.id,
        required this.nom,
        required this.prenoms,
        required this.email,
        required this.telephone,
    });

    factory EditerpOutputModel.fromMap(Map<String, dynamic> json) => EditerpOutputModel(
        id: json["id"],
        nom: json["nom"],
        prenoms: json["prenoms"],
        email: json["email"],
        telephone: json["telephone"],
    );

  get langue => null;

    Map<String, dynamic> toMap() => {
        "id": id,
        "nom": nom,
        "prenoms": prenoms,
        "email": email,
        "telephone": telephone,
    };
}
