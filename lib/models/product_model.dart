class ProductModel {
  final String id;
  final String nama;
  final String harga;
  final String gambar;

  ProductModel({
    required this.id,
    required this.nama,
    required this.harga,
    required this.gambar,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      nama: json['nama'],
      harga: json['harga'],
      gambar: json['gambar'],
    );
  }
}