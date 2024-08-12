import 'package:app/services/ui/apiLoder.dart';

import 'step1_selectLangue.dart';
import 'step5_email.dart';
import 'step6_OTP.dart';
import 'package:flutter/material.dart';

class InscriptionView extends StatefulWidget {
  InscriptionView({super.key});

  @override
  _InscriptionView createState() => _InscriptionView();
}

class _InscriptionView extends State<InscriptionView> {

  @override
  Widget build(BuildContext context) {
    return Step1_SelectLangue(); // Step4_Email(); //
  }
}
