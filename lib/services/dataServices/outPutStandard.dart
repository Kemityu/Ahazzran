
import 'dart:convert';

OutPutStandard outPutStandardFromJson(String str) => OutPutStandard.fromJson(json.decode(str));

String outPutStandardToJson(OutPutStandard data) => json.encode(data.toJson());

class OutPutStandard {
    String status;
    String message;
    String token;

    OutPutStandard({
        required this.status,
        required this.message,
        this.token = ""
    });

    factory OutPutStandard.fromJson(Map<String, dynamic> json) => OutPutStandard(
        status: json["status"],
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
    };
}
