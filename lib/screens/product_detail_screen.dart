import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:tazaj/data/product_data.dart';
import 'package:tazaj/screens/main_navigation.dart';
import 'package:tazaj/utils/app_sizes.dart';
import 'package:tazaj/widgets/bottom_addToCard_bar.dart';
import 'package:tazaj/widgets/text.dart';

import '../entities/product.dart';
import '../utils/app_colors.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  final Function(Product) onAddToCart;

  const ProductDetailScreen(
      {super.key, required this.product, required this.onAddToCart});

  @override
  ProductDetailScreenState createState() => ProductDetailScreenState();
}

class ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      bottomNavigationBar: BottomBar(
          leftWidget: Row(
            children: [
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shape: CircleBorder(),
                ),
                icon: Icon(Icons.remove, color: Colors.red),
                onPressed: () {
                  if (quantity > 1) {
                    setState(() {
                      quantity--;
                    });
                  }
                },
              ),
              SizedBox(width: 8),
              CText(
                txt: quantity.toString(),
                size: 16,
                weight: FontWeight.w600,
              ),
              SizedBox(width: 8),
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shape: CircleBorder(),
                ),
                icon: Icon(Icons.add, color: Colors.red),
                onPressed: () {
                  setState(() {
                    quantity++;
                  });
                },
              ),
            ],
          ),
          rightRight: InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => CartScreen(
                            cartItems: products
                                .map((product) => CartItem(
                                      product: product,
                                      quantity: quantity,
                                    ))
                                .toList(),
                            onUpdateQuantity: (index, quantity) {
                              setState(() {
                                if (quantity <= 0) {
                                  MainNavigationState.cartItems.removeAt(index);
                                } else {
                                  MainNavigationState
                                      .cartItems[index].quantity = quantity;
                                }
                              });
                            },
                          )));
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green, // Background color
                borderRadius: BorderRadius.circular(30), // Rounded pill shape
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '0', // Cart count
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'View cart',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          )),
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Fruit & Vegetables',
          style: TextStyle(
            color: AppColors.appBarTitle,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            icon: Badge.count(
                count: 1,
                child: Icon(LucideIcons.shoppingBag, color: Colors.black)),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(LucideIcons.userCircle, color: Colors.black),
            onPressed: () {
              Navigator.pushNamed(context, '/login');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Product Image
            Container(
                color: AppColors.productCardBg,
                padding: EdgeInsets.symmetric(vertical: 10),
                alignment: Alignment.center,
                child: Image.asset(widget.product.image)),
            // Container(
            //   width: double.infinity,
            //   height: 300,
            //   color: Colors.white,
            //   child: Center(
            //     child: Text(
            //       widget.product.image,
            //       style: TextStyle(fontSize: 120),
            //     ),
            //   ),
            // ),
            // SizedBox(height: 10),
            // Product Details
            Container(
              width: double.maxFinite,
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.name,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.product.weight,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Size',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('500g'),
                        Text('BHD ${widget.product.price.toString()}',
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Better Together',
                    style: TextStyle(
                      color: AppColors.greyText,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 20),
                  // SizedBox(
                  //   height: AppSizes.getScreenHeight(context) * 0.3,
                  //   child: GridView.builder(
                  //     scrollDirection: Axis.horizontal,
                  //     // padding:
                  //     //     EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  //     itemCount: products.length,
                  //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  //       crossAxisCount: 2,
                  //       childAspectRatio: 0.6,
                  //       mainAxisSpacing: 16,
                  //       crossAxisSpacing: 16,
                  //     ),
                  //     itemBuilder: (context, index) {
                  //       final product = products[index];
                  //       return ProductCard(
                  //         product: product,
                  //         onAddToCart: () => widget.onAddToCart(product),
                  //         onTap: () {
                  //           Navigator.push(
                  //             context,
                  //             MaterialPageRoute(
                  //               builder: (context) => ProductDetailScreen(
                  //                 product: product,
                  //                 onAddToCart: widget.onAddToCart,
                  //               ),
                  //             ),
                  //           );
                  //         },
                  //       );
                  //     },
                  //   ),
                  // ),
                  SizedBox(
                    height: AppSizes.getScreenHeight(context) * 0.28,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: betterToGetherProducts.length,
                        itemBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.only(right: 10.0),
                              child: ProductCard(
                                productId: betterToGetherProducts[index].id,
                                index: index,
                                onPressed: () {},
                                product: betterToGetherProducts[index],
                                onAddToCart: () => widget.onAddToCart(
                                  betterToGetherProducts[index],
                                ),
                                onTap: () {
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(
                                  //     builder: (context) => ProductDetailScreen(
                                  //       product: products[index],
                                  //       onAddToCart: widget.onAddToCart,
                                  //     ),
                                  //   ),
                                  // );
                                },
                              ),
                            )),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Shop more for less',
                    style: TextStyle(
                      color: AppColors.greyText,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    height: AppSizes.getScreenHeight(context) * 0.28,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: betterToGetherProducts.length,
                        itemBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.only(right: 10.0),
                              child: ProductCard(
                                productId: betterToGetherProducts[index].id,
                                index: index,
                                onPressed: () {},
                                product: betterToGetherProducts[index],
                                onAddToCart: () => widget.onAddToCart(
                                  betterToGetherProducts[index],
                                ),
                                onTap: () {
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(
                                  //     builder: (context) => ProductDetailScreen(
                                  //       product: products[index],
                                  //       onAddToCart: widget.onAddToCart,
                                  //     ),
                                  //   ),
                                  // );
                                },
                              ),
                            )),
                  ),

                  // Quantity and Add to Cart
                  // Row(
                  //   children: [
                  //     // Quantity Selector
                  //     Container(
                  //       decoration: BoxDecoration(
                  //         border: Border.all(color: Colors.grey),
                  //         borderRadius: BorderRadius.circular(8),
                  //       ),
                  //       child: Row(
                  //         children: [
                  //           IconButton(
                  //             icon: Icon(Icons.remove),
                  //             onPressed: () {
                  //               if (quantity > 1) {
                  //                 setState(() {
                  //                   quantity--;
                  //                 });
                  //               }
                  //             },
                  //           ),
                  //           Text(quantity.toString()),
                  //           IconButton(
                  //             icon: Icon(Icons.add),
                  //             onPressed: () {
                  //               setState(() {
                  //                 quantity++;
                  //               });
                  //             },
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //     SizedBox(width: 20),
                  //     // View Cart Button
                  //     Expanded(
                  //       child: ElevatedButton(
                  //         onPressed: () {
                  //           Navigator.push(
                  //               context,
                  //               MaterialPageRoute(
                  //                   builder: (context) => CartScreen(
                  //                         cartItems: products
                  //                             .map((product) => CartItem(
                  //                                   product: product,
                  //                                   quantity: quantity,
                  //                                 ))
                  //                             .toList(),
                  //                         onUpdateQuantity: (index, quantity) {
                  //                           setState(() {
                  //                             if (quantity <= 0) {
                  //                               MainNavigationState.cartItems
                  //                                   .removeAt(index);
                  //                             } else {
                  //                               MainNavigationState
                  //                                   .cartItems[index]
                  //                                   .quantity = quantity;
                  //                             }
                  //                           });
                  //                         },
                  //                       )));
                  //           // for (int i = 0; i < quantity; i++) {
                  //           //   widget.onAddToCart(widget.product);
                  //           // }
                  //           // Navigator.pop(context);
                  //         },
                  //         child: Text('View cart'),
                  //         style: ElevatedButton.styleFrom(
                  //           backgroundColor: Colors.green,
                  //           foregroundColor: Colors.white,
                  //           padding: EdgeInsets.symmetric(vertical: 16),
                  //           shape: RoundedRectangleBorder(
                  //             borderRadius: BorderRadius.circular(8),
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
