import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {

  // Ganti dengan link mockapi milik kamu
  static const String baseUrl =
      'https://69feecb08c70b15fa3cadd4b.mockapi.io/products';

  static Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data
          .map((item) => ProductModel.fromJson(item))
          .toList();
    } else {
      throw Exception('Gagal mengambil data');
    }
  }
}