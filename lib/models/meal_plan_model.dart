class MealPlan {

  final int id;
  final String namaMenu;
  final String tanggal;

  MealPlan({
    required this.id,
    required this.namaMenu,
    required this.tanggal,
  });

  factory MealPlan.fromJson(
    Map<String, dynamic> json,
  ) {

    return MealPlan(
      id: int.parse(
        json["id"].toString(),
      ),
      namaMenu:
          json["nama_menu"],
      tanggal:
          json["tanggal"],
    );
  }
}