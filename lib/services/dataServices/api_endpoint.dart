class ApiEndpoint {
  // static const mainDomain = "http://192.168.43.1:3000";
  static const mainDomain = "http://192.168.252.218:3000";
  // static const mainDomain = "http://192.168.252.156:3000";

  //Auth
  static const String connexion = "$mainDomain/auth/mobile/connexion";
  static const String inscription = "$mainDomain/auth/mobile/inscription";
  static const String verificationEmail = "$mainDomain/auth/mobile/checkemail";
  static const String motdePasseoublie = "$mainDomain/auth/mobile/motdepasseoublie";
  static const String getInfos = "$mainDomain/api/auth/mobile/getLangueAndRecompenseForUser/{apprenantId}/{langueId}";

  //Langues
  static const String langues = "$mainDomain/api/langues/mobile/getallLangues";

  //niveau

  static const String niveau =
      "$mainDomain/api/niveau/mobile/getNiveau/{points}";

  //contes

  static const String oneContes = "$mainDomain/api/contes/getone/1";
  static const String contes = "$mainDomain/api/contes/getall/5";

  //classement

  static const String classement = "$mainDomain/api/progressions/listeapprenants/1";

  //quiz sur les mots corrects

  static const String evaluation = "$mainDomain/api/cours/getcours/5/1/evaluation";

  //profil

  static const String profil = "$mainDomain/api/progressions/2/1";
  //Editer profil

  static const String editerp = "$mainDomain/auth/editerprofil";

  //Modifier mdp

  static const String modifiermdp = "$mainDomain/auth/changermotdepasse";
  
  //chapitre

  static const String chapitre = "$mainDomain/api/chapitres/cours/38/5";

  //niveau

  static const String niveauE = "$mainDomain/api/cours/getNiveauByPointsOrRecompenses";

  // home

}
