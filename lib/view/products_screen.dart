import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:nesa_task/app_utils/color_palette.dart';
import 'package:nesa_task/app_utils/widgets/product_card.dart';
import 'package:nesa_task/controller/products_controller.dart';
import 'package:nesa_task/view/products_details_screen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final ProductsController controller = Get.put(ProductsController());
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        controller.loadMoreProducts();
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: FaIcon(
            FontAwesomeIcons.bars,
            size: 18,
          ),
        ),
        actions: [
          Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(
                Icons.shopping_cart_outlined,
                size: 25,
              )),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Discover our exclusive \nproducts",
              style: TextStyle(
                  color: ColorPalette.black,
                  fontSize: 25,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 15,
            ),
            Text(
              "In this marketplace, you will find various \ntechnics in the cheapest price",
              style: TextStyle(
                  color: ColorPalette.grey,
                  fontSize: 15,
                  fontWeight: FontWeight.w500),
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Products",
                  style: TextStyle(
                      color: ColorPalette.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  "Show All",
                  style: TextStyle(
                      color: ColorPalette.blue,
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(child: Obx(
              () {
                if (controller.isLoading.value &&
                    controller.productsList.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                return RefreshIndicator(
                  onRefresh: controller.refreshProducts,
                  child: GridView.builder(
                    controller: _scrollController,
                    itemCount: controller.productsList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.6,
                        mainAxisSpacing: 10),
                    itemBuilder: (context, index) {
                      final product = controller.productsList[index];
                      return InkWell(
                          onTap: () {
                            Get.to(
                              () => ProductsDetailsScreen(
                                productId: product.id.toString(),
                              ),
                            );
                          },
                          child: ProductCard(
                            productList: product,
                          ));
                    },
                  ),
                );
              },
            ))
          ],
        ),
      ),
    );
  }
}
