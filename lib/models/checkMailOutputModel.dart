import 'dart:convert';

CheckMail checkMailFromJson(String str) => CheckMail.fromJson(json.decode(str));

String checkMailToJson(CheckMail data) => json.encode(data.toJson());

class CheckMail {
    String email;
    bool inscription;
    bool resetPincode;

    CheckMail({
        required this.email,
        required this.inscription,
        required this.resetPincode,
    });

    factory CheckMail.fromJson(Map<String, dynamic> json) => CheckMail(
        email: json["email"],
        inscription: json["inscription"],
        resetPincode: json["resetPincode"],
    );

    Map<String, dynamic> toJson() => {
        "email": email,
        "inscription": inscription,
        "resetPincode": resetPincode,
    };
}
