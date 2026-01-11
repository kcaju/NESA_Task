import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:nesa_task/app_utils/color_palette.dart';
import 'package:nesa_task/model/products_model.dart';

class ProductCard extends StatelessWidget {
  final Product productList;
  const ProductCard({super.key, required this.productList});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: ColorPalette.grey.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: FaIcon(
              FontAwesomeIcons.heart,
              size: 20,
            ),
          ),
          CachedNetworkImage(
            height: 107,
            fit: BoxFit.contain,
            imageUrl: productList.images?.first ?? "",
            placeholder: (context, url) =>
                const CircularProgressIndicator(strokeWidth: 1),
            errorWidget: (context, url, error) =>
                const Icon(Icons.image_not_supported),
          ),
          const SizedBox(height: 6),
          Text(
            textAlign: TextAlign.center,
            productList.title ?? "",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            productList.description ?? "",
            maxLines: 2,
            style: TextStyle(
              fontSize: 12,
              color: ColorPalette.black.withOpacity(0.6),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "\$ ${productList.price}",
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
