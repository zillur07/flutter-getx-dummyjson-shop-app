
import 'package:dio/dio.dart';

import '../models/product_model.dart';
import '../models/category_model.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Accept': 'application/json',
      },
    ),
  );

  // All Products
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _dio.get('/products');

      final data = ProductResponse.fromJson(response.data);

      return data.products;
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'API Error',
      );
    }
  }

  // All Categories
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dio.get('/products/categories');

      return (response.data as List)
          .map((e) => CategoryModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'API Error',
      );
    }
  }

  // Products By Category
  Future<List<ProductModel>> getProductsByCategory(
    String slug,
  ) async {
    try {
      final response = await _dio.get(
        '/products/category/$slug',
      );

      final data = ProductResponse.fromJson(response.data);

      return data.products;
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'API Error',
      );
    }
  }

  // Single Product
  Future<ProductModel> getSingleProduct(int id) async {
    try {
      final response = await _dio.get('/products/$id');

      return ProductModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'API Error',
      );
    }
  }
}
