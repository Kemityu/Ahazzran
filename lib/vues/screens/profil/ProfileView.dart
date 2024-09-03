import 'package:app/models/profil_output_model.dart';
import 'package:app/services/dataServices/local_storage.dart';
import 'package:app/services/dataServices/profil_api_service.dart';
import 'package:app/services/ui/apiLoder.dart';
import 'package:app/vues/screens/auth/welcomeToAuth.dart';
import 'package:app/vues/screens/home.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileView extends StatefulWidget {
  ProfileView({super.key});
  _ProfileView createState() => _ProfileView();
}

class _ProfileView extends State<ProfileView> with ProfilApiService {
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

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(
            child: ApiLoaderUI(
              text: "Chargement du profil...",
            ),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 30.0,
                  left: 8,
                ),
                child: IconButton(
                  onPressed: () {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => Homeview()));
                  },
                  icon: const Icon(Icons.arrow_back_ios),
                  iconSize: 45,
                ),
              ),
              const SizedBox(
                height: 50,
              ),
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          backgroundColor: UtilsColors.black,
                          radius: 50,
                        ),
                        Positioned(
                          left: 60,
                          top: 66,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: UtilsColors.black,
                                width: 2.0,
                              ),
                            ),
                            child: CircleAvatar(
                              backgroundColor: UtilsColors.white,
                              radius: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 50),
                    Container(
                      width: 351,
                      height: 512,
                      decoration: BoxDecoration(
                        color: UtilsColors.whiteProfile,
                        borderRadius: BorderRadius.circular(21),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            spreadRadius: 1,
                            blurRadius: 3,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0, left: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Niveau',
                                  style: GoogleFonts.basic(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      profils?.niveau ??
                                          'Niveau non disponible',
                                      style: TextStyle(fontSize: 18),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(right: 8.0),
                                      child: Text(
                                        '${profils?.nbreDePoints ?? '0'} XP',
                                        style: TextStyle(fontSize: 18),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                Divider(
                                  color: UtilsColors.black.withOpacity(0.25),
                                  endIndent: 40,
                                  indent: 40,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'E-mail',
                                  style: GoogleFonts.basic(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        String inputValue = "";
                                        return AlertDialog(
                                          title: Text('Saisir votre mail'),
                                          content: Column(
                                            children: [
                                              TextField(
                                                onChanged: (value) {
                                                  inputValue = value;
                                                },
                                                decoration: InputDecoration(
                                                    hintText: profils?.email ??
                                                        'mail non disponible'),
                                              ),
                                            ],
                                          ),
                                          actions: <Widget>[
                                            TextButton(
                                              child: Text("Annuler"),
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                              },
                                            ),
                                            TextButton(
                                              child: Text("OK"),
                                              onPressed: () {
                                                // Vous pouvez utiliser `inputValue` ici si nécessaire
                                                Navigator.of(context)
                                                    .pop(); // Ferme la boîte de dialogue
                                              },
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  child: Container(
                                    height: 35,
                                    child: Text(
                                      profils?.email ?? 'mail non disponible',
                                      style: TextStyle(fontSize: 18),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'Téléphone',
                                  style: GoogleFonts.basic(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal),
                                ),
                                Container(
                                  height: 35,
                                  child: Text(
                                    profils?.telephone ??
                                        'Numéro non disponible',
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'Pseudo',
                                  style: GoogleFonts.basic(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal),
                                ),
                                Container(
                                  height: 35,
                                  child: Text(
                                    profils?.pseudo ?? 'pseudo non disponible',
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'Langue',
                                  style: GoogleFonts.basic(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal),
                                ),
                                Container(
                                  height: 35,
                                  child: Text(
                                    profils?.langue ?? 'Langue non disponible',
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                              ],
                            ),
                          ),
                          Expanded(child: Container()),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 15.0),
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: UtilsColors.red,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  minimumSize: const Size(250, 50),
                                ),
                                onPressed: () async {
                                  await LocalStorage.logout();
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => WelcomeToAuth()),
                                    (Route<dynamic> route) => false,
                                  );
                                },
                                child: Text(
                                  "Déconnexion",
                                  style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.w800,
                                      color: UtilsColors.white,
                                      fontSize: 15),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
  }
}

            */