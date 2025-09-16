// import 'package:flutter/material.dart';


// class GroceryHomePage extends StatefulWidget {
//   @override
//   _GroceryHomePageState createState() => _GroceryHomePageState();
// }

// class _GroceryHomePageState extends State<GroceryHomePage> {
//   // int _currentIndex = 0;
//   // List<CartItem> cartItems = [];

  // void _addToCart(Product product) {
  //   setState(() {
  //     final existingIndex = cartItems.indexWhere((item) => item.product.name == product.name);
  //     if (existingIndex >= 0) {
  //       cartItems[existingIndex].quantity++;
  //     } else {
  //       cartItems.add(CartItem(product: product, quantity: 1));
  //     }
  //   });
  // }

//   void _updateCartQuantity(int index, int quantity) {
//     setState(() {
//       if (quantity <= 0) {
//         cartItems.removeAt(index);
//       } else {
//         cartItems[index].quantity = quantity;
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: IndexedStack(
//         index: _currentIndex,
//         children: [
//           ProductListScreen(onAddToCart: _addToCart),
//           CartScreen(
//             cartItems: cartItems,
//             onUpdateQuantity: _updateCartQuantity,
//           ),
//         ],
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         onTap: (index) => setState(() => _currentIndex = index),
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Stack(
//               children: [
//                 Icon(Icons.shopping_cart),
//                 if (cartItems.isNotEmpty)
//                   Positioned(
//                     right: 0,
//                     child: Container(
//                       padding: EdgeInsets.all(2),
//                       decoration: BoxDecoration(
//                         color: Colors.red,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       constraints: BoxConstraints(
//                         minWidth: 16,
//                         minHeight: 16,
//                       ),
//                       child: Text(
//                         '${cartItems.length}',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 10,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//             label: 'Cart',
//           ),
//         ],
//       ),
//     );
//   }
// }






