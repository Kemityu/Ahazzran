// To parse this JSON data, do
//
//     final infosOutPutModel = infosOutPutModelFromJson(jsonString);

import 'dart:convert';

InfosOutPutModel infosOutPutModelFromJson(String str) => InfosOutPutModel.fromJson(json.decode(str));

String infosOutPutModelToJson(InfosOutPutModel data) => json.encode(data.toJson());

class InfosOutPutModel {
    String langue;
    int recompense;

    InfosOutPutModel({
        required this.langue,
        required this.recompense,
    });

    factory InfosOutPutModel.fromJson(Map<String, dynamic> json) => InfosOutPutModel(
        langue: json["langue"],
        recompense: json["recompense"],
    );

    Map<String, dynamic> toJson() => {
        "langue": langue,
        "recompense": recompense,
    };
}
