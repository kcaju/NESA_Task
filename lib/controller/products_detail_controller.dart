import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:nesa_task/app_utils/color_palette.dart';
import 'package:nesa_task/model/products_detail_model.dart';

class ProductsDetailController extends GetxController {
  var isLoading = false.obs;
  var productDetail = Rxn<ProductsDetailModel>();

  RxInt selectedIndex = 0.obs;

  List<String> images = [];

  /// Fetch product details by ID
  Future<void> fetchProductDetail(String productId) async {
    try {
      isLoading(true);

      final url = Uri.parse("https://dummyjson.com/products/$productId");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        productDetail.value = productsDetailModelFromJson(response.body);
      } else {
        Get.snackbar("Error", "Failed to load product details");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

//for image selection in details page
  void setImages(List<String> productImages) {
    images = productImages;
  }

  String getThumbnail(int index) {
    if (images.isEmpty) return "";
    if (index < images.length) {
      return images[index];
    }
    return images.first; // fallback if less than 3 images
  }

  void onThumbnailSelected(int index) {
    selectedIndex.value = index;
  }

  //editing fuction
  Future<void> updateProduct({
    required String productId,
    required String title,
    required String description,
    required double price,
  }) async {
    try {
      isLoading(true);

      final url = Uri.parse("https://dummyjson.com/products/$productId");

      final response = await http.put(
        url,
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "title": title,
          "description": description,
          "price": price,
        }),
      );

      if (response.statusCode == 200) {
        productDetail.value = productsDetailModelFromJson(response.body);

        Get.snackbar(
          "Success",
          "Product updated successfully",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: ColorPalette.green,
          colorText: ColorPalette.black,
        );
      } else {
        Get.snackbar("Error", "Update failed");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
