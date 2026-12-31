import 'package:dio/dio.dart';
import 'package:dio_api/models/product_model.dart';

class ProductService {
  final Dio dio = Dio(BaseOptions(baseUrl: "https://dummyjson.com"));

  Future<List<ProductModel>> getProducts() async {
    final response = await dio.get("/products");
    final data = response.data['products'] as List;
    return data.map<ProductModel>((json) {
      return ProductModel.fromJson(json);
    }).toList();
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    final response = await dio.get(
      "/products/search",
      queryParameters: {'q': query},
    );
    final data = response.data['products'] as List;
    return data.map<ProductModel>((json) {
      return ProductModel.fromJson(json);
    }).toList();
  }

  Future<ProductModel> getProductDetails(int id) async {
    final response = await dio.get("/products/$id");
    return ProductModel.fromJson(response.data);
  }
}
