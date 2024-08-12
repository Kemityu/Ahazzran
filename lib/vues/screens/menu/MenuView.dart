import 'package:app/models/chapitre_output_model.dart';
import 'package:app/services/dataServices/chapitre_api_service.dart';
import 'package:app/services/ui/apiLoder.dart';
import 'package:app/vues/screens/menu/allChapiter.dart';
import 'package:app/vues/screens/menu/cours/cours.dart';
import 'package:app/vues/screens/menu/popupCours.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class MenuView extends StatefulWidget {
  MenuView({super.key});

  _MenuView createState() => _MenuView();
}

class _MenuView extends State<MenuView> with ChapitreApiService {
  late bool isLoading = false;
  late List<ChapitreOutputModel> listeChapitreCours;

  @override
  void initState() {
    super.initState();
    listeChapitreCours = [];
    onInit();
  }

  onInit() async {
    setState(() {
      isLoading = true;
    });
    await listechapitre()
        .then(
      (value) => () {
        setState(() {
          listeChapitreCours = value;
        });
      },
    )
        .whenComplete(() {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    var chapCurrent = listeChapitreCours
        .firstWhere((chapitre) => chapitre.estTermine == false, orElse: () => new ChapitreOutputModel(nomChapitre: "nomChapitre", codeChapitre: '654', estTermine: false, enCours: false, cours: [Cour(coursId: 1, nomCours: "nomCours", estTermine: false, enCours: false), Cour(coursId: 5, nomCours: "nomCours", estTermine: false, enCours: false)]));
    var indexChapCurrent = listeChapitreCours
        .indexWhere((chapitre) => chapitre.estTermine == false);

        print(chapCurrent.nomChapitre);
        print(indexChapCurrent + 1);

    return isLoading
        ? ApiLoaderUI()
        : Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: 50,
                child: topTitle(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 30),
                      Align(
                        alignment: Alignment.center,
                        child: 
                        Container(
                            width: MediaQuery.of(context).size.width / 1.5,
                            margin: EdgeInsets.symmetric(horizontal: 15),
                            decoration: BoxDecoration(
                              // color: UtilsColors.green,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child:
                            //  ListView.builder(
                            //   itemCount: 1,
                            //     itemBuilder: (BuildContext context, index) {
                            //   return Chapitres(chapitres: chapCurrent);
                            // })

                            Column(
                              children: [
                                Align(
                                    alignment: Alignment.center,
                                    child: Cours(
                                      false,
                                      'f',
                                    )),
                                SizedBox(
                                  height: 30,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      'assets/imgs/case1.png',
                                      width: 80,
                                    ),
                                    Expanded(child: SizedBox()),
                                    Align(
                                        alignment: Alignment.centerRight,
                                        child: Cours(true, 'f')),
                                  ],
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                Row(
                                  children: [
                                    Align(
                                        alignment: Alignment.centerLeft,
                                        child: Cours(false, 'ec')),
                                    Expanded(child: SizedBox()),
                                    Image.asset(
                                      'assets/imgs/case1.png',
                                      width: 80,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      'assets/imgs/case1.png',
                                      width: 80,
                                    ),
                                    Expanded(child: SizedBox()),
                                    Align(
                                        alignment: Alignment.centerRight,
                                        child: Cours(true, 'af')),
                                  ],
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                Row(
                                  children: [
                                    Align(
                                        alignment: Alignment.centerLeft,
                                        child: Cours(false, 'af')),
                                    Expanded(child: SizedBox()),
                                    Image.asset(
                                      'assets/imgs/case1.png',
                                      width: 80,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 50,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 5,
                                      color: UtilsColors.myOrange,
                                    ),
                                    Expanded(
                                        child: Align(
                                            alignment: Alignment.center,
                                            child: Cours(true, 'af'))),
                                    Container(
                                      width: 50,
                                      height: 5,
                                      color: UtilsColors.myOrange,
                                    ),
                                  ],
                                ),
                              ],
                            

                            // LayoutBuilder(builder: (context, constraints) {
                            //   return ListView.separated(
                            //       itemBuilder: (context, index) {
                            //         return Align(
                            //             alignment: index % 2 == 0
                            //                 ? Alignment.centerRight
                            //                 : Alignment.centerLeft,
                            //             child: Cours(true));
                            //       },
                            //       separatorBuilder: (context, index) {
                            //         return SizedBox(height: 10);
                            //       },
                            //       itemCount: 5);
                            // }

                            //  [
                            //   Align(
                            //     child: Cours(false),
                            //     alignment: Alignment.centerLeft,
                            //   )
                            // ]
                            // children: chapitres
                            //     .map((chapitre) => buildChapitreWidget(chapitre))
                            //     .toList(),

                            )),
                      ),
                      //SizedBox(height: 50,),
                      Container(
                        margin:
                            EdgeInsets.symmetric(vertical: 50, horizontal: 30),
                        padding: EdgeInsets.all(15),
                        width: MediaQuery.of(context).size.width,
                        height: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(16)),
                          color: UtilsColors.myBlue,
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: MediaQuery.of(context).size.width,
                              //color: UtilsColors.black,
                              child: Text(
                                //listeChapitreCours[indexChapCurrent + 2].nomChapitre,
                                'Chapitre 2',
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  fontFamily: 'MontserratA',
                                  fontWeight: FontWeight.w700,
                                  color: UtilsColors.white,
                                  fontSize: 22,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              //color: UtilsColors.black,
                              child: Text(
                                //listeChapitreCours[indexChapCurrent + 1].nomChapitre,
                                'Les pronoms personnels',
                                textAlign: TextAlign.left,
                                style: TextStyle(
                                  fontFamily: 'MontserratA',
                                  fontWeight: FontWeight.w700,
                                  color: UtilsColors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 3,
                              color: UtilsColors.white,
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              //color: UtilsColors.black,
                              child: Text(
                                //listeChapitreCours[indexChapCurrent + 1].cours.length.toString(),
                                '10 leçons',
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  fontFamily: 'MontserratA',
                                  fontWeight: FontWeight.w700,
                                  color: UtilsColors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )
            ]),
          );
  }

  Widget topTitle() {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: UtilsColors.black40,
                blurRadius: 5,
              )
            ],
            color: UtilsColors.myOrange,
          ),
          width: MediaQuery.of(context).size.width,
          height: 50,
          child: Row(
            children: [
              GestureDetector(
                  onTap: () {
                    showCustomModalBottomSheet(context);
                  },
                  child: Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                        color: UtilsColors.white,
                        borderRadius: BorderRadius.all(Radius.circular(7))),
                    child: Icon(
                      Icons.arrow_drop_down_rounded,
                      color: UtilsColors.myOrange,
                      size: 20,
                    ),
                  )),
              SizedBox(
                width: 15,
              ),
              Container(
                width: 2,
                height: 30,
                color: UtilsColors.white,
              ),
              SizedBox(
                width: 15,
              ),
              Text(
                'Chapitre 1:',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'MontserratA',
                    fontWeight: FontWeight.w700,
                    color: UtilsColors.white,
                    fontSize: 18),
              ),
              SizedBox(
                width: 5,
              ),
              Text(
                'Les salutations',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: 'MontserratA',
                    fontWeight: FontWeight.w700,
                    color: UtilsColors.white,
                    fontSize: 16),
              ),
            ],
          ),
        ),
        Container(
          height: 3,
          width: MediaQuery.of(context).size.width,
          color: UtilsColors.black40,
        ),
      ],
    );
  }

  Widget Cours(bool pair, String etat) {
    Color contour;
    Color fond;
    if (etat == 'ec') {
      contour = UtilsColors.white;
      fond = UtilsColors.myOrange;
    } else if (etat == 'f') {
      contour = UtilsColors.myOrange;
      fond = UtilsColors.myOrange;
    } else {
      contour = UtilsColors.myOrange;
      fond = UtilsColors.black40.withOpacity(0.2);
    }
    return Container(
        //color: UtilsColors.black,
        child: GestureDetector(
      onTap: () {
        popupCours(context, etat);
      },
      child: Stack(
        children: [
          Transform.rotate(
            angle: pair ? 0.7 : 2.4,
            child: ClipOval(
              child: Container(
                width: 100,
                height: 80,
                decoration: BoxDecoration(
                  color: contour,
                ),
              ),
            ),
          ),
          Positioned(
            top: 3,
            left: 3,
            child: Transform.rotate(
              angle: pair ? 0.7 : 2.4,
              child: ClipOval(
                child: Container(
                  width: 93,
                  height: 73,
                  decoration: BoxDecoration(
                    color: UtilsColors.backgroundColor,
                    // borderRadius: BorderRadius.all(Radius.circular(10)),
                    // border: Border.all(color: Colors.red, width: 5),
                    // shape: BoxShape.rectangle,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 10,
            left: 10,
            child: Transform.rotate(
              angle: pair ? 0.7 : 2.4,
              child: ClipOval(
                child: Container(
                  width: 80,
                  height: 60,
                  decoration: BoxDecoration(
                    color: fond,
                    // borderRadius: BorderRadius.all(Radius.circular(10)),
                    // border: Border.all(color: Colors.red, width: 5),
                    // shape: BoxShape.rectangle,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    ));
  }

  void showCustomModalBottomSheet(BuildContext context) {
    showCupertinoModalBottomSheet(
      context: context,
      builder: (context) => CustomModalBottomSheet(),
    );
  }
}
