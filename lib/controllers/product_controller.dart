import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductController {
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final url = Uri.parse('https://fakestoreapi.com/products');

      // 👇 Add your headers here
      final headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        // Example: 'Authorization': 'Bearer YOUR_TOKEN_HERE',
      };

      final response = await http.get(url, headers: headers);

      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);

        if (decodedData is List) {
          return decodedData
              .map((item) => ProductModel.fromJson(item))
              .toList();
        } else {
          throw Exception('Unexpected response format (not a list)');
        }
      } else {
        throw Exception(
            'Failed to fetch products (Status: ${response.statusCode})');
      }
    } catch (e) {
      print('Error fetching products: $e');
      throw Exception('Error fetching products: $e');
    }
  }
}
