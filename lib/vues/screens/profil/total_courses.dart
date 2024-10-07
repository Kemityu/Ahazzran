import 'package:app/models/profil_output_model.dart';
import 'package:app/services/dataServices/Editerp_api_service.dart';
import 'package:app/services/dataServices/profil_api_service.dart';
import 'package:app/vues/utils/color.dart';
import 'package:flutter/material.dart';

class TotalCourses extends StatefulWidget {
  TotalCourses({super.key});
  _TotalCourses createState() => _TotalCourses();
}

class _TotalCourses extends State<TotalCourses>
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

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 100,
      decoration: BoxDecoration(
        color: UtilsColors.myOrange,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text('tesr'),
    );
  }
}
