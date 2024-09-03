class ProfilOutputModel {
  int? id;
  String? nom;
  String? prenoms;
  String? email;
  int? nbreDePoints;
  String? niveau;
  String? langue;
  String? telephone;
  String? pseudo;

  ProfilOutputModel({
    this.id,
    this.nom,
    this.prenoms,
    this.email,
    this.nbreDePoints,
    this.niveau,
    this.langue,
    this.telephone,
    this.pseudo,
  });

  factory ProfilOutputModel.fromMap(Map<String, dynamic> json) {
    return ProfilOutputModel(
        //id: json["id"] as int?,
        nom: json["nom"] as String?,
        prenoms: json["prenoms"] as String?,
        email: json["email"],
        nbreDePoints: json["nbreDePoints"] as int?,
        niveau: json["niveau"],
        langue: json["langue"],
        pseudo: json["pseudo"],
        telephone: 'telephone' //json["telephone"] as String?,
        );
  }

  Map<String, dynamic> toMap() => {
        "id": id,
        "nom": nom,
        "prenoms": prenoms,
        "email": email,
        "nbreDePoints": nbreDePoints,
        "niveau": niveau,
        "langue": langue,
        "telephone": telephone,
        "pseudo": pseudo,
      };

  Object? toJson() {}
}
