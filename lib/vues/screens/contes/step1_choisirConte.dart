/*


              */

import 'package:app/models/conte_output_model.dart';
import 'package:app/services/dataServices/conte_api_service.dart';
import 'package:app/services/ui/apiLoder.dart';
import 'package:app/vues/components/conte.dart';
import 'package:app/vues/screens/contes/ContesView.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Step1_ChoisirConte extends StatefulWidget {
  final void Function(String a, String b, String c, bool d, String e) nextStep;
  Step1_ChoisirConte({super.key, required this.nextStep});

  _Step1_ChoisirConte createState() => _Step1_ChoisirConte();
}

class _Step1_ChoisirConte extends State<Step1_ChoisirConte>
    with ConteApiService {
  List<ContesOutputModel> contes = [];
  int? selectedContainerIndex;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    onInit();
  }

  onInit() async {
    List<ContesOutputModel> fetchedContes = await listeconte();
    setState(() {
      contes = fetchedContes;
      isLoading = false;
    });
  }

  void onContainerSelected(int index) {
    setState(() {
      selectedContainerIndex = index;
    });
    saveSelectedConte(contes[index].nom);
  }

  Future<void> saveSelectedConte(String? conte) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_conte', conte ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(
            child: ApiLoaderUI(
              text: "Chargement des contes...",
            ),
          )
        : Container(
            padding: EdgeInsets.all(15),
            width: MediaQuery.of(context).size.width,
            height: 10,
            //color: UtilsColors.red,
            child: Column(
              children: [
                ContesWidget(), // Ajout du nouveau widget ici
                SizedBox(height: 25),
                Expanded(
                    child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 20),
                        child: GridView.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    //crossAxisSpacing: 10,
                                    mainAxisSpacing: 10,
                                    mainAxisExtent: 210),
                            itemCount: contes.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                  onTap: () {
                                    widget.nextStep(
                                        contes[index].nom,
                                        contes[index].contenuConte,
                                        contes[index].audioConte,
                                        contes[index].active,
                                        contes[index].image);
                                  },
                                  child: Conte(
                                    titre: contes[index].nom,
                                    like: contes[index].active,
                                    image: contes[index].image,
                                  ));
                            })))
              ],
            ));
  }
}

class ContesWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
        child: Container(
      height: 119,
      width: 363,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/imgs/contes.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      UtilsColors.black.withOpacity(0.4),
                      UtilsColors.white.withOpacity(0)
                    ])),
          ),
          Positioned(
            left: 16,
            bottom: 16,
            top: 75,
            child: Text(
              'Contes',
              style: TextStyle(
                  fontFamily: 'MontserratA',
                  fontWeight: FontWeight.w700,
                  color: UtilsColors.white,
                  fontSize: 24),
            ),
          ),
        ],
      ),
    ));
  }
}
