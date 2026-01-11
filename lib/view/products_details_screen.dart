import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:nesa_task/app_utils/color_palette.dart';
import 'package:nesa_task/app_utils/widgets/review_card.dart';
import 'package:nesa_task/controller/products_detail_controller.dart';
import 'package:nesa_task/view/edit_product_detail_screen.dart';

class ProductsDetailsScreen extends StatefulWidget {
  final String productId;
  const ProductsDetailsScreen({super.key, required this.productId});

  @override
  State<ProductsDetailsScreen> createState() => _ProductsDetailsScreenState();
}

class _ProductsDetailsScreenState extends State<ProductsDetailsScreen> {
  final List<Color> thumbColors = [
    ColorPalette.green.withOpacity(0.3),
    ColorPalette.purple.withOpacity(0.3),
    ColorPalette.pink.withOpacity(0.3),
  ];

  final ProductsDetailController controller =
      Get.put(ProductsDetailController());

  @override
  void initState() {
    controller.fetchProductDetail(widget.productId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorPalette.lightblue,
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: ColorPalette.white,
                      borderRadius: BorderRadius.circular(5)),
                  child: Icon(Icons.arrow_back_ios))),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: FaIcon(
                FontAwesomeIcons.heart,
                size: 25,
              ),
            ),
          ],
        ),
        body: Obx(
          () {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            final product = controller.productDetail.value;

            if (product == null) {
              return const Center(child: Text("No product data"));
            }
            controller.setImages(product.images ?? []);

            return Column(
              children: [
                //main container
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                        color: ColorPalette.white,
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20))),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //products image
                          ClipPath(
                            clipper: BottomWaveClipper(),
                            child: Container(
                              padding: EdgeInsets.only(
                                  bottom: 50, right: 10, top: 10, left: 12),
                              decoration: BoxDecoration(
                                  color: ColorPalette.grey.withOpacity(0.1)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: thumbColors[controller
                                            .selectedIndex.value
                                            .clamp(0, thumbColors.length - 1)],
                                        radius: 120,
                                        backgroundImage:
                                            controller.images.isNotEmpty
                                                ? CachedNetworkImageProvider(
                                                    controller.getThumbnail(
                                                        controller.selectedIndex
                                                            .value),
                                                  )
                                                : null,
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      Column(
                                        children: List.generate(
                                          3,
                                          (index) {
                                            return GestureDetector(
                                              onTap: () {
                                                controller
                                                    .onThumbnailSelected(index);
                                              },
                                              child: Container(
                                                height: 50,
                                                width: 45,
                                                margin: const EdgeInsets.only(
                                                    bottom: 10),
                                                padding: EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                    image: controller
                                                            .images.isNotEmpty
                                                        ? DecorationImage(
                                                            image:
                                                                CachedNetworkImageProvider(
                                                              controller
                                                                  .getThumbnail(
                                                                      index),
                                                            ),
                                                            fit: BoxFit.cover,
                                                          )
                                                        : null,
                                                    border: Border.all(
                                                      color: controller
                                                                  .selectedIndex
                                                                  .value ==
                                                              index
                                                          ? ColorPalette.violet
                                                          : Colors.transparent,
                                                      width: 2,
                                                    ),
                                                    color: thumbColors[index],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5)),
                                              ),
                                            );
                                          },
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "\$ ${product.price}",
                                    style: TextStyle(
                                        color: ColorPalette.blue,
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Container(
                                      width: 70,
                                      margin: EdgeInsets.only(right: 50),
                                      padding: EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(5),
                                              topRight: Radius.circular(12)),
                                          color: ColorPalette.pink
                                              .withOpacity(0.2)),
                                      child: Text(
                                        product.availabilityStatus ??
                                            "In Stock",
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: ColorPalette.white),
                                      ),
                                    )
                                  ],
                                ),
                                Padding(
                                  padding: EdgeInsets.only(left: 7),
                                  child: Text(
                                    product.title ?? "",
                                    style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: ColorPalette.black),
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 7, top: 10),
                                  child: Row(
                                    children: [
                                      Text(
                                        product.category?.toUpperCase() ?? "",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: ColorPalette.black
                                                .withOpacity(0.7)),
                                      ),
                                      Spacer(),
                                      Text(
                                        "Rating: ${product.rating}",
                                        style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: ColorPalette.black
                                                .withOpacity(0.7)),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                //2 tabbar one for descption other for list of reviews
                                DefaultTabController(
                                  length: 2,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      TabBar(
                                        indicatorSize: TabBarIndicatorSize.tab,
                                        indicator: BoxDecoration(
                                          color: ColorPalette.blue
                                              .withOpacity(0.1),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        labelColor: ColorPalette.black,
                                        unselectedLabelColor:
                                            ColorPalette.black.withOpacity(0.6),
                                        labelStyle: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                        tabs: const [
                                          Tab(
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 16),
                                              child: Text("Description"),
                                            ),
                                          ),
                                          Tab(
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 16),
                                              child: Text("Reviews"),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 15),
                                      SizedBox(
                                        height:
                                            120, // fixed height so it doesn’t break scroll
                                        child: TabBarView(
                                          children: [
                                            /// DESCRIPTION TAB
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 7),
                                              child: Text(
                                                product.description ?? "",
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  color: ColorPalette.black
                                                      .withOpacity(0.6),
                                                ),
                                              ),
                                            ),

                                            ///REVIEWS TAB
                                            ListView.builder(
                                              scrollDirection: Axis.horizontal,
                                              itemCount:
                                                  product.reviews?.length,
                                              itemBuilder: (context, index) {
                                                final reviews =
                                                    product.reviews?[index];
                                                return ReviewCard(
                                                  reviews: reviews!,
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                //stock and qr code
                                Padding(
                                  padding: EdgeInsets.only(left: 7),
                                  child: Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Stock : ${product.stock}",
                                            maxLines: 2,
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: ColorPalette.black
                                                  .withOpacity(0.6),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          //edit button
                                          InkWell(
                                            onTap: () async {
                                              final result = await Get.to(
                                                () => EditProductDetailScreen(
                                                  productId:
                                                      product.id.toString(),
                                                  title: product.title!,
                                                  description:
                                                      product.description!,
                                                  price:
                                                      product.price!.toDouble(),
                                                ),
                                              );

                                              if (result == true) {
                                                controller.fetchProductDetail(
                                                    product.id.toString());
                                              }
                                            },
                                            child: Container(
                                              padding: EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                color: ColorPalette.green,
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              child: Row(
                                                children: [
                                                  FaIcon(
                                                    FontAwesomeIcons.edit,
                                                    size: 18,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Text(
                                                    "Edit Product",
                                                    style: TextStyle(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: ColorPalette.black
                                                          .withOpacity(0.6),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      Spacer(),
                                      Container(
                                        height: 150,
                                        width: 150,
                                        decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: CachedNetworkImageProvider(
                                                product.meta?.qrCode ??
                                                    "https://cdn.dummyjson.com/public/qr-code.png",
                                              ),
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(5)),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                //add to cart button
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20),
                  margin: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
                  decoration: BoxDecoration(
                      color: ColorPalette.violet,
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FaIcon(
                        FontAwesomeIcons.cartShopping,
                        size: 18,
                        color: ColorPalette.white,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        "ADD TO CART",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: ColorPalette.white,
                        ),
                      )
                    ],
                  ),
                )
              ],
            );
          },
        ));
  }
}

class BottomWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, size.height - 40);

    path.quadraticBezierTo(
      size.width * 0.25,
      size.height,
      size.width * 0.5,
      size.height - 30,
    );

    path.quadraticBezierTo(
      size.width * 0.75,
      size.height - 60,
      size.width,
      size.height - 40,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
