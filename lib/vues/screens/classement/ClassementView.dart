import 'package:app/models/classement_output_model.dart';
import 'package:app/services/dataServices/classement_api_service.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ClassementView extends StatefulWidget {
  ClassementView({super.key});

  _ClassementView createState() => _ClassementView();
}

class _ClassementView extends State<ClassementView> with ClassementApiService {
  List<ClassementOutputModel> classement = [];
  final ScrollController _controller = ScrollController();
  int? selectedContainerIndex;
  List<bool> isUnlocked = [];

  get navigateToTestPage => null;

  @override
  void initState() {
    super.initState();
    onInit();
  }

  onInit() async {
    // Récupérer la liste des classements depuis le service API
    List<ClassementOutputModel> fetchedClassement = await listeclassement();
    print(fetchedClassement.toList());

    // Trier la liste des classements par XP en ordre décroissant
    fetchedClassement.sort((a, b) => (b.xp ?? 0).compareTo(a.xp ?? 0));

    // Assigner les rangs en ordre croissant
    for (int i = 0; i < fetchedClassement.length; i++) {
      fetchedClassement[i].rang = i + 1;
    }

    setState(() {
      classement = fetchedClassement.cast<ClassementOutputModel>();
      isUnlocked = List<bool>.filled(classement.length, false);
    });
  }

  void onContainerSelected(int index) {
    setState(() {
      selectedContainerIndex = index;
      isUnlocked[index] = true;
    });
  }

  Future<void> saveSelectedClassement(String? classement) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_classement', classement ?? '');
    print(
        'Classement sauvegardé : $classement'); // Ajouté pour vérifier la sauvegarde
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Container(
            padding: EdgeInsets.all(30),
            width: MediaQuery.of(context).size.width,
            height: 10,
            //color: UtilsColors.red,
            child: Column(children: [
              Center(
                  child: Container(
                height: 119,
                width: 363,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/imgs/class.png'),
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
                        'Classement',
                        style: TextStyle(
                            fontFamily: 'MontserratA',
                            fontWeight: FontWeight.w700,
                            color: UtilsColors.white,
                            fontSize: 24),
                      ),
                    ),
                  ],
                ),
              )),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Expanded(child: SizedBox()),
                  Text(
                    '6 ieme / 250 apprenants',
                    style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w500,
                        color: UtilsColors.black,
                        fontSize: 17),
                  ),
                ],
              ),
              Expanded(
                  child: Container(
                // rwidth: 10,
                // padding: EdgeInsets.symmetric(horizontal: 5),
                height: 10,
                //color: UtilsColors.black,
                child: ListView.builder(
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Container(
                        // width: 299,
                        height: 55,
                        alignment: Alignment.centerLeft,
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 12),
                        decoration: BoxDecoration(
                          //color: UtilsColors.myBlueS,
                          border: Border.all(
                            color: UtilsColors.myBlueS,
                            width: 2.0,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                                alignment: Alignment.center,
                                child: Text(
                              "rdscd",
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.w500,
                                  color: UtilsColors.black,
                                  fontSize: 17),
                            )),
                            Expanded(
                                child:
                                    SizedBox()), // Espacement entre le rang et l'email
                            Align(
                                alignment: Alignment.center,
                                child: Text(
                              "rdscd",
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.w500,
                                  color: UtilsColors.black,
                                  fontSize: 17),
                            )),
                            SizedBox(
                              width: 15,
                            ),
                            Align(
                                alignment: Alignment.center,
                                child: Text(
                              "rdscd",
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.w500,
                                  color: UtilsColors.black,
                                  fontSize: 17),
                            )),
                            SizedBox(
                              width: 5,
                            ),
                            Align(
                                alignment: Alignment.center,
                                child: Image.asset(
                                  'assets/imgs/case1.png',
                                  width: 10,
                                )),
                          ],
                        ),
                      );
                    }),
              ))
            ])));
  }
}
