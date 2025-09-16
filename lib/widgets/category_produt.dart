import 'package:flutter/material.dart';
import 'package:tazaj/models/category_product_model.dart';
import 'package:tazaj/utils/app_images.dart';
import 'package:tazaj/widgets/text.dart';

class CategoryProdutBox extends StatelessWidget {
  const CategoryProdutBox({super.key, required this.categoryProduct});

  final CategoryProduct categoryProduct;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Image.asset(
          height: 50,
          categoryProduct.image,
        ),
        SizedBox(
          height: 5,
        ),
        CText(
          txt: categoryProduct.name,
          size: 11,
        )
      ],
    );
  }
}
