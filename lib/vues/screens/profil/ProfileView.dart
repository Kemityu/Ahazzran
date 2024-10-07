import 'package:app/models/editerp_output_model.dart';
import 'package:app/models/profil_output_model.dart';
import 'package:app/services/dataServices/Editerp_api_service.dart';
import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/services/dataServices/profil_api_service.dart';
import 'package:app/services/ui/apiLoder.dart';
import 'package:app/vues/screens/auth/welcomeToAuth.dart';
import 'package:app/vues/screens/home.dart';
import 'package:app/vues/screens/profil/card_details.dart';
import 'package:app/vues/screens/profil/progression.dart';
import 'package:app/vues/screens/profil/total_courses.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileView extends StatefulWidget {
  ProfileView({super.key});
  _ProfileView createState() => _ProfileView();
}

class _ProfileView extends State<ProfileView>
    with ProfilApiService, EditerpApiService {
  ProfilOutputModel? profils;
  String? profilId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    onInit();
  }

  Future<void> onInit() async {
    try {
      ProfilOutputModel fetchedProfils = await getProfil();
      print(fetchedProfils);
      setState(() {
        profils = fetchedProfils;
        profilId = profils?.id.toString();
        isLoading = false;
      });
    } catch (e) {
      print('Erreur lors de la récupération des profils : $e');
    }
  }

  void _showEditDialog({
    required String title,
    required String currentValue,
    required String field,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String inputValue = currentValue;
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          title: Text(
            title,
            style:
                GoogleFonts.basic(fontSize: 14, fontWeight: FontWeight.normal),
          ),
          content: Container(
            width: 100,
            height: 110,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 3,
                  color: UtilsColors.backgroundColor,
                ),
                SizedBox(height: 20),
                TextField(
                  onChanged: (value) {
                    inputValue = value;
                  },
                  decoration: InputDecoration(hintText: currentValue),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text("Annuler",
                  style: GoogleFonts.basic(
                      fontSize: 14, fontWeight: FontWeight.normal)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text("Confirmer",
                  style: GoogleFonts.basic(
                      fontSize: 14, fontWeight: FontWeight.normal)),
              onPressed: () {
                _updateUserProfile(field, inputValue);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showEditDialogAll({
    required String title,
    required String email,
    required String telephone,
    required String pseudo,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String inputEmail = email;
        String inputTelephone = telephone;
        String inputPseudo = pseudo;
        return AlertDialog(
          title: Text(
            title,
            style:
                GoogleFonts.basic(fontSize: 14, fontWeight: FontWeight.normal),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Champ pour email
              TextField(
                onChanged: (value) {
                  inputEmail = value;
                },
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: email,
                ),
              ),
              SizedBox(height: 10),
              // Champ pour téléphone
              TextField(
                onChanged: (value) {
                  inputTelephone = value;
                },
                decoration: InputDecoration(
                  labelText: 'Téléphone',
                  hintText: telephone,
                ),
              ),
              SizedBox(height: 10),
              // Champ pour pseudo
              TextField(
                onChanged: (value) {
                  inputPseudo = value;
                },
                decoration: InputDecoration(
                  labelText: 'Pseudo',
                  hintText: pseudo,
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: Text("Annuler",
                  style: GoogleFonts.basic(
                      fontSize: 14, fontWeight: FontWeight.normal)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text("Confirmer",
                  style: GoogleFonts.basic(
                      fontSize: 14, fontWeight: FontWeight.normal)),
              onPressed: () {
                // Mettre à jour le profil avec les nouvelles données
                _updateUserProfile(inputEmail, inputTelephone, inputPseudo);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _updateUserProfile(String field, String newValue,
      [String? inputPseudo]) async {
    try {
      EditerpOutputModel dataToSend = EditerpOutputModel();

      if (field == 'email') {
        dataToSend.email = newValue;
      } else if (field == 'telephone') {
        dataToSend.telephone = int.tryParse(newValue);
      } else if (field == 'pseudo') {
        dataToSend.pseudo = newValue;
      }

      EditerpOutputModel? response = await editerP(dataToSend);

      if (response != null) {
        setState(() {
          if (field == 'email') {
            profils?.email = response.email;
          } else if (field == 'telephone') {
            profils?.telephone = response.telephone?.toString();
          } else if (field == 'pseudo') {
            profils?.pseudo = response.pseudo;
          }
        });
        print('Mise à jour du profil réussie');
      } else {
        print('Échec de la mise à jour du profil');
      }
    } catch (e) {
      print('Erreur lors de la mise à jour du profil : $e');
    }
  }

   @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    String firstLetter = (profils?.pseudo?.isNotEmpty ?? false)
        ? profils!.pseudo![0].toUpperCase()
        : "";

    return Scaffold(
      backgroundColor: UtilsColors.green,
      extendBody: true,
      body: isLoading
          ? Center(
              child: ApiLoaderUI(
                text: "Chargement du profil...",
              ),
            )
          : Stack(
              children: [
                Column(
                  children: [
                    Container(
                      height: screenHeight * 0.2,
                      width: screenWidth,
                      decoration: BoxDecoration(color: UtilsColors.green),
                    ),
                    Expanded(
                      child: Container(
                        width: screenWidth,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(25),
                            topRight: Radius.circular(25),
                          ),
                          color: Colors.white,
                        ),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 8.0, left: 15, right: 15, bottom: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 50),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Profil',
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.bold,
                                        fontSize: 25,
                                      ),
                                    ),
                                    Container(
                                      height: 34,
                                      width: 85,
                                      decoration: BoxDecoration(
                                        color: UtilsColors.myOrange,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            '${profils?.nbreDePoints ?? '0'}',
                                            style: const TextStyle(
                                              fontFamily: 'Montserrat',
                                              fontWeight: FontWeight.bold,
                                              fontSize: 20,
                                              color: Colors.white,
                                            ),
                                          ),
                                          Image.asset("assets/imgs/cauri.png"),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  profils?.pseudo ?? 'pseudo non disponible',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  profils?.email ?? 'mail non disponible',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  profils?.langue ?? 'Langue non disponible',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w900,
                                    fontSize: 15,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  profils?.telephone ?? 'Numéro non disponible',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Divider(
                                  thickness: 3,
                                  color: UtilsColors.myBlueS,
                                  indent: 10,
                                  endIndent: 10,
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: UtilsColors.myOrange,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      minimumSize: const Size(150, 50),
                                    ),
                                    onPressed: () {},
                                    child: Text(
                                      "Éditer profil",
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.w800,
                                        color: UtilsColors.white,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Progression(),
                                const SizedBox(height: 20),
                                Center(
                                  child: Column(
                                    children: [
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: UtilsColors.green,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          minimumSize: const Size(250, 50),
                                        ),
                                        onPressed: () {},
                                        child: Text(
                                          "Modifier mon mot de passe",
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontWeight: FontWeight.w800,
                                            color: UtilsColors.white,
                                            fontSize: 15,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: UtilsColors.myOrange,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          minimumSize: const Size(250, 50),
                                        ),
                                        onPressed: () async {
                                          await LocalStorage.logout();
                                          Navigator.of(context).pushAndRemoveUntil(
                                            MaterialPageRoute(
                                              builder: (context) => WelcomeToAuth(),
                                            ),
                                            (Route<dynamic> route) => false,
                                          );
                                        },
                                        child: Text(
                                          "Déconnexion",
                                          style: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontWeight: FontWeight.w800,
                                            color: UtilsColors.white,
                                            fontSize: 15,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: (screenHeight * 0.2) - 50,
                  left: (screenWidth - 100) / 2,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        width: 3.0,
                        color: UtilsColors.myOrange,
                      ),
                    ),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 50,
                      child: Text(
                        firstLetter,
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w500,
                          fontSize: 50,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       Padding(
    //         padding: const EdgeInsets.only(
    //           top: 30.0,
    //           left: 8,
    //         ),
    //         child: IconButton(
    //           onPressed: () {
    //             Navigator.pushReplacement(context,
    //                 MaterialPageRoute(builder: (context) => Homeview()));
    //           },
    //           icon: const Icon(Icons.arrow_back_ios),
    //           iconSize: 35,
    //         ),
    //       ),
    //       const SizedBox(
    //         height: 50,
    //       ),
    //       Center(
    //         child: Column(
    //           children: [
    //             Stack(
    //               children: [
    //                 Container(
    //                   width: 100, // Largeur de l'image
    //                   height: 100, // Hauteur de l'image
    //                   decoration: BoxDecoration(
    //                       color: UtilsColors.white,
    //                       shape: BoxShape.circle,
    //                       border: Border.all(
    //                         color: UtilsColors.green,
    //                         width: 2.0,
    //                       ),
    //                       image: DecorationImage(
    //                           image: AssetImage("assets/imgs/logo.png"))),
    //                 ),
    //                 Positioned(
    //                   left: 70,
    //                   top: 70,
    //                   child: GestureDetector(
    //                     onTap: () {
    //                       _showEditDialogAll(
    //                         title: 'Modifier vos données',
    //                         email:
    //                             profils?.email ?? 'mail non disponible',
    //                         telephone: profils?.telephone ??
    //                             'Telephone non disponible',
    //                         pseudo: profils?.pseudo ??
    //                             'pseudo non disponible',
    //                       );
    //                     },
    //                     child: Container(
    //                       height: 30,
    //                       width: 30,
    //                       decoration: BoxDecoration(
    //                         shape: BoxShape.circle,
    //                         border: Border.all(
    //                           color: UtilsColors.green,
    //                           width: 1.0,
    //                         ),
    //                       ),
    //                       child: CircleAvatar(
    //                         backgroundColor: UtilsColors.white,
    //                         radius: 15,
    //                         child: Icon(
    //                           Icons.edit,
    //                           color: UtilsColors.black40,
    //                         ),
    //                       ),
    //                     ),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //             const SizedBox(height: 50),
    //             Container(
    //               width: 351,
    //               height: 512,
    //               decoration: BoxDecoration(
    //                 color: UtilsColors.whiteProfile,
    //                 borderRadius: BorderRadius.circular(21),
    //                 boxShadow: [
    //                   BoxShadow(
    //                     color: Colors.black.withOpacity(0.25),
    //                     spreadRadius: 1,
    //                     blurRadius: 3,
    //                     offset: Offset(0, 3),
    //                   ),
    //                 ],
    //               ),
    //               child: Column(
    //                 children: [
    //                   Padding(
    //                     padding:
    //                         const EdgeInsets.only(top: 8.0, left: 20),
    //                     child: Column(
    //                       crossAxisAlignment: CrossAxisAlignment.start,
    //                       children: [
    //                         Text(
    //                           'Niveau',
    //                           style: GoogleFonts.basic(
    //                               fontSize: 14,
    //                               fontWeight: FontWeight.normal),
    //                         ),
    //                         Row(
    //                           mainAxisAlignment:
    //                               MainAxisAlignment.spaceBetween,
    //                           children: [
    //                             Text(
    //                               profils?.niveau ??
    //                                   'Niveau non disponible',
    //                               style: TextStyle(fontSize: 18),
    //                             ),
    //                             Padding(
    //                               padding: EdgeInsets.only(right: 8.0),
    //                               child: Text(
    //                                 '${profils?.nbreDePoints ?? '0'} XP',
    //                                 style: TextStyle(fontSize: 18),
    //                               ),
    //                             ),
    //                           ],
    //                         ),
    //                         const SizedBox(
    //                           height: 15,
    //                         ),
    //                         Divider(
    //                           color: UtilsColors.black.withOpacity(0.25),
    //                           endIndent: 40,
    //                           indent: 40,
    //                         ),
    //                         const SizedBox(height: 10),
    //                         // Email Section
    //                         Text(
    //                           'E-mail',
    //                           style: GoogleFonts.basic(
    //                               fontSize: 14,
    //                               fontWeight: FontWeight.normal),
    //                         ),
    //                         GestureDetector(
    //                           onTap: () {
    //                             _showEditDialog(
    //                               title: 'E-mail',
    //                               currentValue: profils?.email ??
    //                                   'mail non disponible',
    //                               field: 'email',
    //                             );
    //                           },
    //                           child: Container(
    //                             height: 35,
    //                             child: Text(
    //                               profils?.email ?? 'mail non disponible',
    //                               style: TextStyle(fontSize: 18),
    //                             ),
    //                           ),
    //                         ),
    //                         const SizedBox(
    //                           height: 10,
    //                         ),
    //                         // Phone Section
    //                         Text(
    //                           'Téléphone',
    //                           style: GoogleFonts.basic(
    //                               fontSize: 14,
    //                               fontWeight: FontWeight.normal),
    //                         ),
    //                         GestureDetector(
    //                           onTap: () {
    //                             _showEditDialog(
    //                               title: 'Téléphone',
    //                               currentValue: profils?.telephone ??
    //                                   'Numéro non disponible',
    //                               field: 'telephone',
    //                             );
    //                           },
    //                           child: Container(
    //                             height: 35,
    //                             child: Text(
    //                               profils?.telephone ??
    //                                   'Numéro non disponible',
    //                               style: TextStyle(fontSize: 18),
    //                             ),
    //                           ),
    //                         ),
    //                         const SizedBox(
    //                           height: 10,
    //                         ),
    //                         // Pseudo Section
    //                         Text(
    //                           'Pseudo',
    //                           style: GoogleFonts.basic(
    //                               fontSize: 14,
    //                               fontWeight: FontWeight.normal),
    //                         ),
    //                         GestureDetector(
    //                           onTap: () {
    //                             _showEditDialog(
    //                               title: 'PSeudo',
    //                               currentValue: profils?.pseudo ??
    //                                   'pseudo non disponible',
    //                               field: 'pseudo',
    //                             );
    //                           },
    //                           child: Container(
    //                             height: 35,
    //                             child: Text(
    //                               profils?.pseudo ??
    //                                   'pseudo non disponible',
    //                               style: TextStyle(fontSize: 18),
    //                             ),
    //                           ),
    //                         ),
    //                         const SizedBox(
    //                           height: 10,
    //                         ),
    //                         Text(
    //                           'Langue',
    //                           style: GoogleFonts.basic(
    //                               fontSize: 14,
    //                               fontWeight: FontWeight.normal),
    //                         ),
    //                         Container(
    //                           height: 35,
    //                           child: Text(
    //                             profils?.langue ??
    //                                 'Langue non disponible',
    //                             style: TextStyle(fontSize: 18),
    //                           ),
    //                         ),
    //                         const SizedBox(
    //                           height: 10,
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                   Expanded(child: Container()),
    //                   Padding(
    //                     padding: const EdgeInsets.only(bottom: 15.0),
    //                     child: Align(
    //                       alignment: Alignment.bottomCenter,
    //                       child: ElevatedButton(
    //                         style: ElevatedButton.styleFrom(
    //                           backgroundColor: UtilsColors.myOrange,
    //                           shape: RoundedRectangleBorder(
    //                             borderRadius: BorderRadius.circular(10),
    //                           ),
    //                           minimumSize: const Size(250, 50),
    //                         ),
    //                         onPressed: () async {
    //                           await LocalStorage.logout();
    //                           Navigator.of(context).pushAndRemoveUntil(
    //                             MaterialPageRoute(
    //                                 builder: (context) =>
    //                                     WelcomeToAuth()),
    //                             (Route<dynamic> route) => false,
    //                           );
    //                         },
    //                         child: Text(
    //                           "Déconnexion",
    //                           style: TextStyle(
    //                               fontFamily: 'Montserrat',
    //                               fontWeight: FontWeight.w800,
    //                               color: UtilsColors.white,
    //                               fontSize: 15),
    //                         ),
    //                       ),
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             ),
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );

