// To parse this JSON data, do
//
//     final topbaroutputmodel = topbaroutputmodelFromJson(jsonString);

import 'dart:convert';

Topbaroutputmodel topbaroutputmodelFromJson(String str) => Topbaroutputmodel.fromJson(json.decode(str));

String topbaroutputmodelToJson(Topbaroutputmodel data) => json.encode(data.toJson());

class Topbaroutputmodel {
    String langue;
    int recompense;

    Topbaroutputmodel({
        required this.langue,
        required this.recompense,
    });

    factory Topbaroutputmodel.fromJson(Map<String, dynamic> json) => Topbaroutputmodel(
        langue: json["langue"],
        recompense: json["recompense"],
    );

    Map<String, dynamic> toJson() => {
        "langue": langue,
        "recompense": recompense,
    };
}
