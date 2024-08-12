import 'dart:convert';

MdpOublieOutputModel mdpOublieOutputModelFromJson(String str) => MdpOublieOutputModel.fromJson(json.decode(str));

String mdpOublieOutputModelToJson(MdpOublieOutputModel data) => json.encode(data.toJson());

class MdpOublieOutputModel {
    String? email;
    String? password;
    String? confirmPassword;
    String? otp;

    MdpOublieOutputModel({
        this.email,
        this.password,
        this.confirmPassword,
        this.otp,
    });

    factory MdpOublieOutputModel.fromJson(Map<String, dynamic> json) => MdpOublieOutputModel(
        email: json["email"],
        password: json["password"],
        confirmPassword: json["confirmPassword"],
        otp: json["otp"],
    );

    Map<String, dynamic> toJson() => {
        "email": email,
        "password": password,
        "confirmPassword": confirmPassword,
        "otp": otp,
    };
}
