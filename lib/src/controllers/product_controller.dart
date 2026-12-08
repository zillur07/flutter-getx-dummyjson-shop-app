
import 'package:get/get.dart';

import '../models/product_model.dart';
import '../models/category_model.dart';
import '../services/api_service.dart';

class ProductController extends GetxController {
  final ApiService apiService = ApiService();

  // Products
  final RxList<ProductModel> products = <ProductModel>[].obs;

  // Categories
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;

  // Selected Category
  final RxString selectedCategory = ''.obs;

  // Product Loading
  final RxBool isLoading = false.obs;

  // Category Loading
  final RxBool isCategoryLoading = false.obs;

  // Error
  final RxString errorMessage = ''.obs;
  final RxString categoryError = ''.obs;

  // Single Product
  final Rxn<ProductModel> singleProduct = Rxn<ProductModel>();

  final RxBool isDetailsLoading = false.obs;
  final RxString detailsError = ''.obs;

  @override
  void onInit() {
    super.onInit();

    fetchCategories();
    fetchProducts();
  }

  // Fetch Categories
  Future<void> fetchCategories() async {
    try {
      isCategoryLoading.value = true;
      categoryError.value = '';

      final result = await apiService.getCategories();

      categories.assignAll(result);
    } catch (e) {
      categoryError.value = e.toString();
    } finally {
      isCategoryLoading.value = false;
    }
  }

  // Fetch All Products
  Future<void> fetchProducts() async {
    selectedCategory.value = '';

    await loadProducts(
      () => apiService.getProducts(),
    );
  }

  // Fetch Products By Category
  Future<void> fetchProductsByCategory(String slug) async {
    selectedCategory.value = slug;

    await loadProducts(
      () => apiService.getProductsByCategory(slug),
    );
  }

  // Common Product Loading Method
  Future<void> loadProducts(
    Future<List<ProductModel>> Function() apiCall,
  ) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await apiCall();

      products.assignAll(result);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // Single Product
  Future<void> fetchSingleProduct(int id) async {
    try {
      isDetailsLoading.value = true;
      detailsError.value = '';
      singleProduct.value = null;

      final result = await apiService.getSingleProduct(id);

      singleProduct.value = result;
    } catch (e) {
      detailsError.value = e.toString();
    } finally {
      isDetailsLoading.value = false;
    }
  }
}
