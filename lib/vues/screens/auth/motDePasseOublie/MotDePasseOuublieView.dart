import '../inscription/step1_selectLangue.dart';
import '../inscription/step5_email.dart';
import '../inscription/step6_OTP.dart';
import 'step1_email.dart';
import 'package:flutter/material.dart';

class MotDePasseOuublieView extends StatefulWidget {
  MotDePasseOuublieView({super.key});

  @override
  _MotDePasseOuublieView createState() => _MotDePasseOuublieView();
}

class _MotDePasseOuublieView extends State<MotDePasseOuublieView> {
  @override
  Widget build(BuildContext context) {
    return Step1_Email(); // Step4_Email(); //
  }
}
