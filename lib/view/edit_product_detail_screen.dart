import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:nesa_task/app_utils/color_palette.dart';
import 'package:nesa_task/controller/products_detail_controller.dart';

class EditProductDetailScreen extends StatelessWidget {
  final String productId;
  final String title;
  final String description;
  final double price;

  EditProductDetailScreen({
    super.key,
    required this.productId,
    required this.title,
    required this.description,
    required this.price,
  });

  final ProductsDetailController controller =
      Get.find<ProductsDetailController>();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    titleController.text = title;
    descController.text = description;
    priceController.text = price.toString();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ColorPalette.lightblue,
      appBar: AppBar(
        title: const Text(
          "Edit Product",
          style:
              TextStyle(color: ColorPalette.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Product Title",
                style: TextStyle(
                    color: ColorPalette.black, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 10,
              ),
              _inputField(
                controller: titleController,
                icon: FontAwesomeIcons.tag,
              ),
              const SizedBox(height: 15),
              Text(
                "Description",
                style: TextStyle(
                    color: ColorPalette.black, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 10,
              ),

              _inputField(
                controller: descController,
                maxLines: 3,
                icon: FontAwesomeIcons.alignLeft,
              ),
              const SizedBox(height: 15),
              Text(
                "Price",
                style: TextStyle(
                    color: ColorPalette.black, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 10,
              ),

              _inputField(
                controller: priceController,
                keyboardType: TextInputType.number,
                icon: FontAwesomeIcons.indianRupeeSign,
              ),
              SizedBox(
                height: 30,
              ),

              /// Update button
              Obx(() {
                return GestureDetector(
                  onTap: controller.isLoading.value
                      ? null
                      : () async {
                          controller.updateProduct(
                            productId: productId,
                            title: titleController.text.trim(),
                            description: descController.text.trim(),
                            price: double.parse(priceController.text.trim()),
                          );
                          await Future.delayed(
                              const Duration(milliseconds: 300));
                          Get.back();
                        },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: ColorPalette.violet,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: controller.isLoading.value
                        ? const Center(
                            child:
                                CircularProgressIndicator(color: Colors.white),
                          )
                        : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FaIcon(
                                FontAwesomeIcons.penToSquare,
                                color: ColorPalette.white,
                                size: 18,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "UPDATE PRODUCT",
                                style: TextStyle(
                                  color: ColorPalette.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  /// Text field widget
  Widget _inputField({
    required TextEditingController controller,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(
          icon,
        ),
        filled: true,
        fillColor: ColorPalette.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
