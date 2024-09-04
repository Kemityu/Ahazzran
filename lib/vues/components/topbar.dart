import 'package:app/models/chapitre_output_model.dart';
import 'package:app/models/topbarOutput.dart';
import 'package:app/services/dataServices/auth_api_service.dart';
import 'package:app/services/dataServices/chapitre_api_service.dart';
import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/services/dataServices/topbarApiService.dart';
import 'package:water_drop_nav_bar/water_drop_nav_bar.dart';

import '../screens/menu/MenuView.dart';
import '../utils/color.dart';
import 'package:flutter/material.dart';

class TopbarComponent extends StatefulWidget {
  final Widget currentWidget;

  TopbarComponent({super.key, required this.currentWidget});

  _TopbarComponent createState() => _TopbarComponent();
}

class _TopbarComponent extends State<TopbarComponent>
    with AuthApiService, ChapitreApiService, Topbarapiservice {
  bool isLoading = false;
  late String langue ='';
  late int recompense =0;
  late List<ChapitreOutputModel> listeChapitreCours = [];
  @override
  void initState() {
    super.initState();
    onInit();
  }

onInit() async {
  setState(() {
    isLoading = true;
  });

  try {

    Topbaroutputmodel? topBarInfo = await getTopBar();

    if (topBarInfo != null) {
      // Utilise directement le topBarInfo
      Topbaroutputmodel info = topBarInfo;

      var value = await listechapitre();

      setState(() {
        listeChapitreCours = value;
        langue = info.langue;
        recompense = info.recompense;
      });
    } else {
      print("Aucune information de barre supérieure n'a été récupérée.");
    }
  } catch (error) {
    print("error: $error");
  } finally {
    setState(() {
      isLoading = false;
    });
  }
}//

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(color: UtilsColors.myBlue, boxShadow: [
        BoxShadow(color: UtilsColors.black, blurRadius: 5, offset: Offset(0, 3))
      ]),
      width: MediaQuery.of(context).size.width,
      height: 90,
      child: Row(
        children: [
          Text(
            langue,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: 'MontserratA',
                fontWeight: FontWeight.w700,
                color: UtilsColors.white,
                fontSize: 24),
          ),
          Expanded(child: SizedBox()),
          Row(
            children: [
              Text(
                '5',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'MontserratA',
                    fontWeight: FontWeight.w500,
                    color: UtilsColors.white,
                    fontSize: 20),
              ),
              SizedBox(width: 5),
              Icon(Icons.favorite, color: Colors.white),
            ],
          ),
          SizedBox(width: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                recompense.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'MontserratA',
                    fontWeight: FontWeight.w500,
                    color: UtilsColors.white,
                    fontSize: 20),
              ),
              Icon(Icons.whatshot, color: Colors.white),
              SizedBox(width: 5),
            ],
          )
        ],
      ),
    );
  }
}
