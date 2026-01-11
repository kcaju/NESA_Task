import 'package:flutter/material.dart';
import 'package:nesa_task/app_utils/color_palette.dart';
import 'package:nesa_task/model/products_detail_model.dart';

class ReviewCard extends StatelessWidget {
  final Review reviews;
  const ReviewCard({super.key, required this.reviews});

  @override
  Widget build(BuildContext context) {
    final DateTime parsedDate = DateTime.parse(reviews.date!.toString());
    final String formattedDate = "${parsedDate.day.toString().padLeft(2, '0')}-"
        "${parsedDate.month.toString().padLeft(2, '0')}-"
        "${parsedDate.year}";
    return Container(
      width: 220,
      margin: EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: ColorPalette.lightblue.withOpacity(0.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            reviews.reviewerName ?? "",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              Text(
                reviews.rating.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(
                width: 5,
              ),
              buildRatingStars((reviews.rating ?? 0).toDouble()),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            reviews.comment ?? "",
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: ColorPalette.black.withOpacity(0.6),
            ),
          ),
          SizedBox(
            height: 2,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              formattedDate,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: ColorPalette.violet),
            ),
          )
        ],
      ),
    );
  }
}

Widget buildRatingStars(double rating) {
  return Row(
    children: List.generate(5, (index) {
      if (index < rating.floor()) {
        return const Icon(Icons.star, size: 14, color: ColorPalette.amber);
      } else if (index < rating && rating % 1 != 0) {
        return const Icon(Icons.star_half, size: 14, color: ColorPalette.amber);
      } else {
        return const Icon(Icons.star_border,
            size: 14, color: ColorPalette.amber);
      }
    }),
  );
}
