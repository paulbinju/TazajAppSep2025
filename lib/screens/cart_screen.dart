import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:tazaj/widgets/text.dart';

import '../entities/product.dart';
import '../utils/app_colors.dart';

class CartScreen extends StatefulWidget {
  final List<CartItem> cartItems;
  final Function(int, int) onUpdateQuantity;

  CartScreen({required this.cartItems, required this.onUpdateQuantity});

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool _showTextarea = false;
  String _specialRequest = '';

  double get totalAmount {
    return widget.cartItems.fold(
        0, (sum, item) => sum + (item.product.price * item.quantity));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cart',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            CText(
              txt: 'Tazaj Fruit & Vegetables',
              size: 12,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(LucideIcons.shoppingBag, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Cart Items
          Expanded(
            child: ListView.builder(
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];
                return Container(
                  // margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      // Product Image
                      Expanded(
                        flex: 3,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                              width: 90,
                              height: 90,
                              color: AppColors.productCardBg,
                              padding: EdgeInsets.symmetric(vertical: 10),
                              alignment: Alignment.center,
                              child: Image.asset(item.product.image)),
                        ),
                      ),

                      SizedBox(width: 10),
                      // Product Details
                      Expanded(
                        flex: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.product.name,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              item.product.weight,
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 11,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'BHD ${item.product.price.toStringAsFixed(3)}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Quantity Controls
                      Expanded(
                        flex: 2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.remove_circle_outline),
                            Text(
                              item.quantity.toString(),
                              style: TextStyle(fontSize: 16),
                            ),
                            Icon(Icons.add_circle_outline),
                          ],
                        ),
                      ),

                      // Row(
                      //   children: [
                      //     IconButton(
                      //       icon: Icon(Icons.remove_circle_outline),
                      //       onPressed: () {
                      //         onUpdateQuantity(index, item.quantity - 1);
                      //       },
                      //     ),
                      //     Text(
                      //       item.quantity.toString(),
                      //       style: TextStyle(fontSize: 16),
                      //     ),
                      //     IconButton(
                      //       icon: Icon(Icons.add_circle_outline),
                      //       onPressed: () {
                      //         onUpdateQuantity(index, item.quantity + 1);
                      //       },
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                );
              },
            ),
          ),
          // Special Requests
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Special requests',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                InkWell(
                  onTap: () {
                    setState(() {
                      _showTextarea = !_showTextarea;
                    });
                  },
                  child: Row(
                    children: [
                      Icon(Icons.chat_bubble_outline),
                      SizedBox(width: 8),
                      CText(
                          txt: 'Any Special Requests?',
                          size: 14,
                          color: Colors.grey[600]),
                    ],
                  ),
                ),
                if (_showTextarea) ...[
                  SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextField(
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Enter your special requests here...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(12),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _specialRequest = value;
                        });
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
          // Payment Summary
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Payment summary',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CText(
                      txt: 'Bag total',
                      color: AppColors.greyText,
                    ),
                    CText(
                      txt: 'BHD ${totalAmount.toStringAsFixed(3)}',
                      color: AppColors.greyText,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CText(
                      txt: 'Delivery fee',
                      color: AppColors.greyText,
                    ),
                    CText(
                      txt: 'BHD -0.000',
                      color: AppColors.greyText,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CText(
                      txt: 'Service fee',
                      color: AppColors.greyText,
                    ),
                    CText(
                      txt: 'BHD -0.100',
                      color: AppColors.greyText,
                    ),
                  ],
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total amount',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'BHD ${totalAmount.toStringAsFixed(3)}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      child: Text('Add Items'),
                    ),
                    SizedBox(width: 16),
                    SizedBox(
                      width: 130,
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('Checkout'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 5),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
