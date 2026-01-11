import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:nesa_task/model/products_model.dart';

class ProductsController extends GetxController {
  /// Observables
  var isLoading = false.obs;
  var productsList = <Product>[].obs;

  /// Pagination
  int limit = 10;
  int skip = 0;
  int total = 0;

  /// API URL
  final String _baseUrl = "https://dummyjson.com/products";

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  /// Fetch products (with pagination)
  Future<void> fetchProducts({bool isLoadMore = false}) async {
    try {
      isLoading(true);

      final url = Uri.parse("$_baseUrl?limit=$limit&skip=$skip");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final ProductsModel productsModel =
            productsModelFromJson(response.body);

        total = productsModel.total ?? 0;

        if (isLoadMore) {
          productsList.addAll(productsModel.products ?? []);
        } else {
          productsList.assignAll(productsModel.products ?? []);
        }
      } else {
        Get.snackbar("Error", "Failed to load products");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  /// Load next page
  void loadMoreProducts() {
    if (productsList.length < total) {
      skip += limit;
      fetchProducts(isLoadMore: true);
    }
  }

  /// Refresh products
  Future<void> refreshProducts() async {
    skip = 0;
    await fetchProducts();
  }
}
