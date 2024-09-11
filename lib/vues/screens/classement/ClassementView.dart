import 'package:app/models/classement_output_model.dart';
import 'package:app/services/dataServices/classementAprenant.dart';
import 'package:app/services/dataServices/classement_api_service.dart';
import 'package:app/services/ui/apiLoder.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ClassementView extends StatefulWidget {
  ClassementView({super.key});

  @override
  _ClassementView createState() => _ClassementView();
}

class _ClassementView extends State<ClassementView>
    with ClassementApiService, ClassementAprenantApiService {
  List<ClassementOutputModel> classement = [];
  final ScrollController _controller = ScrollController();
  int? selectedContainerIndex;
  List<bool> isUnlocked = [];
  int? learnerRank;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    onInit();
  }

  Future<void> onInit() async {
    try {
      // Récupérer la liste des classements depuis le service API
      List<ClassementOutputModel> fetchedClassement = await listeclassement();

      // Récupérer le rang de l'apprenant dans la liste des classements
      learnerRank = await fetchLearnerRank();

      // Trier la liste des classements par XP en ordre décroissant
      fetchedClassement.sort((a, b) => (b.xp).compareTo(a.xp));

      // Assigner les rangs en ordre croissant
      for (int i = 0; i < fetchedClassement.length; i++) {
        fetchedClassement[i].rang = i + 1;
      }

      setState(() {
        classement = fetchedClassement;
        isUnlocked = List<bool>.filled(classement.length, false);
        isLoading = false;
      });
    } catch (e) {
      print('Error fetching classement: $e');
    }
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
    print('Classement sauvegardé : $classement');
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(
            child: ApiLoaderUI(
              text: "Chargement du classement...",
            ),
          )
        : Expanded(
            child: Container(
              padding: EdgeInsets.all(30),
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  Center(
                    child: Container(
                      height: 119,
                      width: 363,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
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
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15)),
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  UtilsColors.black.withOpacity(0.4),
                                  UtilsColors.white.withOpacity(0)
                                ],
                              ),
                            ),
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
                                fontSize: 24,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: SizedBox()),
                      Text(
                        '${learnerRank} / ${classement.length}',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w500,
                          color: UtilsColors.black,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Container(
                      child: classement.isNotEmpty
                          ? ListView.builder(
                              itemCount: classement.length,
                              itemBuilder: (context, index) {
                                final item = classement[index];
                                return Container(
                                  height: 55,
                                  alignment: Alignment.centerLeft,
                                  margin: const EdgeInsets.only(bottom: 10),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 5, horizontal: 12),
                                  decoration: BoxDecoration(
                                    color: index+1 ==learnerRank ? UtilsColors.myOrange : Colors.transparent ,
                                    border: Border.all(
                                      color: index+1 ==learnerRank ? UtilsColors.myOrange : UtilsColors.myBlueS,
                                      width: index+1 ==learnerRank ? 4.0 : 2.0,
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Align(
                                        alignment: Alignment.center,
                                        child: Text(
                                          item.rang.toString(),
                                          textAlign: TextAlign.left,
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontWeight: FontWeight.w500,
                                            color: index+1 ==learnerRank ? UtilsColors.white :UtilsColors.black,
                                            fontSize: 17,
                                          ),
                                        ),
                                      ),
                                      Expanded(child: SizedBox()),
                                      Align(
                                        alignment: Alignment.center,
                                        child: Text(
                                          item.pseudo ?? 'N/A',
                                          textAlign: TextAlign.left,
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontWeight: FontWeight.w500,
                                            color:index+1 ==learnerRank ? UtilsColors.white : UtilsColors.black,
                                            fontSize: 17,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 15),
                                      Align(
                                        alignment: Alignment.center,
                                        child: Text(
                                          item.xp.toString(),
                                          textAlign: TextAlign.left,
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontWeight: FontWeight.w500,
                                            color: index+1 ==learnerRank ? UtilsColors.white :UtilsColors.black,
                                            fontSize: 17,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      Align(
                                        alignment: Alignment.center,
                                        child: Image.asset(
                                          'assets/imgs/case1.png',
                                          width: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            )
                          : Center(child: Text('Aucun classement disponible')),
                    ),
                  ),
                ],
              ),
            ),
          );
  }
}
