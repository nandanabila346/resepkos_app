class ShoppingItem {
  final int id;
  final String namaBarang;
  final int status;

  ShoppingItem({
    required this.id,
    required this.namaBarang,
    required this.status,
  });

  factory ShoppingItem.fromJson(
      Map<String, dynamic> json) {

    return ShoppingItem(
      id: int.parse(
        json["id"].toString(),
      ),
      namaBarang:
          json["nama_barang"],
      status: int.parse(
        json["status"].toString(),
      ),
    );
  }
}