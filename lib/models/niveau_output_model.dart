class NiveauOutputModel {
  int? niveauId;
  String nom;

  NiveauOutputModel({
    this.niveauId,
    this.nom = 'Debutant',
  });

  factory NiveauOutputModel.fromMap(Map<String, dynamic> json) =>
      NiveauOutputModel(
        niveauId: json["niveauId"],
        nom: json["nom"],
      );

  Map<String, dynamic> toMap() => {
        "niveauId": niveauId,
        "nom": nom,
      };
}
