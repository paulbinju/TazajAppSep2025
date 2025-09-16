import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tazaj/cubits/home_provider.dart';
import 'package:tazaj/data/product_data.dart';
import 'package:tazaj/entities/product.dart';
import 'package:tazaj/screens/cart_screen.dart';
import 'package:tazaj/utils/app_colors.dart';
import 'package:tazaj/widgets/bottom_addToCard_bar.dart';
import 'package:tazaj/widgets/text.dart';

class ListinpageBottomBar extends StatelessWidget {
  const ListinpageBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CounterProvider>(context);

    return BottomBar(
      leftWidget: CText(
        txt:
            'BHD - ${products.firstWhere((pro) => pro.id == provider.selectedId).price}',
        color: AppColors.greyText,
        weight: FontWeight.bold,
      ),
      rightRight: ElevatedButton(
          style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.green)),
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CartScreen(
                          cartItems: products
                              .map((product) => CartItem(
                                    product: product,
                                    quantity: 1,
                                  ))
                              .toList(),
                          onUpdateQuantity: (p0, p1) {},
                        )));
          },
          child: CText(
            txt: 'Add to Cart',
            color: Colors.white,
          )),
      // rightRight: IconButton(
      //   style: IconButton.styleFrom(
      //     backgroundColor: Colors.white,
      //     shape: CircleBorder(),
      //   ),
      //   icon: Icon(Icons.add, color: Colors.black),
      //   onPressed: () {
      //     // setState(() {
      //     //   quantity++;
      //     // });
      //   },
      // )
    );
  }
}
