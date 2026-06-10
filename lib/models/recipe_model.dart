class Recipe {
  final int id;
  final String namaResep;
  final String bahan;
  final String langkah;
  final int biaya;

  Recipe({
    required this.id,
    required this.namaResep,
    required this.bahan,
    required this.langkah,
    required this.biaya,
  });

  factory Recipe.fromJson(
    Map<String, dynamic> json,
  ) {
    return Recipe(
      id: int.parse(json['id'].toString()),
      namaResep: json['nama_resep'],
      bahan: json['bahan'],
      langkah: json['langkah'],
      biaya: int.parse(json['biaya'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama_resep': namaResep,
      'bahan': bahan,
      'langkah': langkah,
      'biaya': biaya,
    };
  }
}