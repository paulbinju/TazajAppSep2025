import 'package:flutter/material.dart';
import 'package:tazaj/utils/app_sizes.dart';
import 'package:tazaj/widgets/category_produt.dart';

import '../data/product_data.dart';

class CategoryProductRow extends StatelessWidget {
  const CategoryProductRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: categoryProducts.map((item) {
          return GestureDetector(
            onTap: () {
              // Handle tap
            },
            child: Padding(
              padding: EdgeInsets.only(right: 20),
              child: CategoryProdutBox(categoryProduct: item),
            ),
          );
        }).toList(), // Important: convert map result to List<Widget>
      ),
    );

    // return SizedBox(
    //   height: 100,

    //   child: ListView.builder(

    //     scrollDirection: Axis.horizontal,
    //     padding: EdgeInsets.symmetric(horizontal: 10),
    //     itemCount: categoryProducts.length,
    //     itemBuilder: (context, index) {
    //       final category = categoryProducts[index];
    //       // final isSelected = category == selectedCategory;
    //       return Padding(
    //         padding: const EdgeInsets.only(right: 8.0),
    //         child: GestureDetector(
    //             onTap: () {
    //               // setState(() {
    //               //   selectedCategory = category;
    //               // });
    //             },
    //             child: CategoryProdutBox(
    //               categoryProduct: category,
    //             )),
    //       );
    //     },
    //   ),
    // );
  }
}
