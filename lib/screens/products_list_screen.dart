import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tazaj/utils/app_fonts.dart';
import 'package:tazaj/utils/app_images.dart';
import 'package:tazaj/utils/app_sizes.dart';
import 'package:tazaj/utils/app_svgs.dart';
import 'package:tazaj/widgets/svg_picture.dart';
import 'package:tazaj/widgets/text.dart';

import '../cubits/home_provider.dart';
import '../data/product_data.dart';
import '../entities/product.dart';
import '../utils/app_colors.dart';
import '../widgets/category_product_row.dart';
import '../widgets/product_card.dart';
import '../widgets/text_field.dart';
import 'product_detail_screen.dart';

// List<Product> products = [
//   Product(
//     name: 'Sweet Banana - Ecuador',
//     weight: '500 g-Approx. 3-5pcs',
//     price: 0.525,
//     image: AppImages.banana,
//     category: 'Fresh Fruit',
//   ),
//   Product(
//     name: 'Sweet Banana - Ecuador',
//     weight: '500 g-Approx. 3-5pcs',
//     price: 0.525,
//     image: AppImages.tomato,
//     category: 'Vegetables',
//   ),
//   Product(
//     name: 'Cucumber - KSA',
//     weight: '500 g-Approx. 4-5pcs',
//     price: 0.525,
//     image: AppImages.cucumber,
//     category: 'Vegetables',
//   ),
//   Product(
//     name: 'Carrot - Australia',
//     weight: '500 g-Approx. 4-6pcs',
//     price: 0.525,
//     image: AppImages.carrot,
//     category: 'Vegetables',
//   ),
//   Product(
//     name: 'Sweet Banana - Ecuador',
//     weight: '500 g-Approx. 3-5pcs',
//     price: 0.525,
//     image: AppImages.banana,
//     category: 'Fresh Fruit',
//   ),
//   Product(
//     name: 'Sweet Banana - Ecuador',
//     weight: '500 g-Approx. 3-5pcs',
//     price: 0.525,
//     image: AppImages.tomato,
//     category: 'Vegetables',
//   ),
//   Product(
//     name: 'Cucumber - KSA',
//     weight: '500 g-Approx. 4-5pcs',
//     price: 0.525,
//     image: AppImages.cucumber,
//     category: 'Vegetables',
//   ),
//   Product(
//     name: 'Carrot - Australia',
//     weight: '500 g-Approx. 4-6pcs',
//     price: 0.525,
//     image: AppImages.carrot,
//     category: 'Vegetables',
//   ),
//   Product(
//     name: 'Sweet Banana - Ecuador',
//     weight: '500 g-Approx. 3-5pcs',
//     price: 0.525,
//     image: AppImages.banana,
//     category: 'Fresh Fruit',
//   ),
//   Product(
//     name: 'Sweet Banana - Ecuador',
//     weight: '500 g-Approx. 3-5pcs',
//     price: 0.525,
//     image: AppImages.tomato,
//     category: 'Vegetables',
//   ),
//   Product(
//     name: 'Cucumber - KSA',
//     weight: '500 g-Approx. 4-5pcs',
//     price: 0.525,
//     image: AppImages.cucumber,
//     category: 'Vegetables',
//   ),
//   Product(
//     name: 'Carrot - Australia',
//     weight: '500 g-Approx. 4-6pcs',
//     price: 0.525,
//     image: AppImages.carrot,
//     category: 'Vegetables',
//   ),
// ];

// class ProductListScreen extends StatefulWidget {
//   final Function(Product) onAddToCart;

//   const ProductListScreen({super.key, required this.onAddToCart});

//   @override
//   ProductListScreenState createState() => ProductListScreenState();
// }

// class ProductListScreenState extends State<ProductListScreen> {
//   List<String> categories = [
//     'All',
//     'Deals',
//     'Fresh Fruit',
//     'Vegetables',
//     'Herbs & Lettuce',
//     'Dried Fruit'
//   ];
//   String selectedCategory = 'All';

//   // List<Product> products = [
//   //   Product(
//   //     name: 'Sweet Banana - Ecuador',
//   //     weight: '500 g',
//   //     price: 0.525,
//   //     image: '🍌',
//   //     category: 'Fresh Fruit',
//   //   ),
//   //   Product(
//   //     name: 'Sweet Banana - Ecuador',
//   //     weight: '500 g',
//   //     price: 0.525,
//   //     image: '🍅',
//   //     category: 'Vegetables',
//   //   ),
//   //   Product(
//   //     name: 'Cucumber - KSA',
//   //     weight: '500 g',
//   //     price: 0.525,
//   //     image: '🥒',
//   //     category: 'Vegetables',
//   //   ),
//   //   Product(
//   //     name: 'Carrot - Australia',
//   //     weight: '500 g',
//   //     price: 0.525,
//   //     image: '🥕',
//   //     category: 'Vegetables',
//   //   ),
//   // ];

//   int activeIndex = 0;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leadingWidth: 50,

//         leading: Padding(
//           padding: EdgeInsets.only(left: 15),
//           child: Image.asset(
//             AppImages.logo,
//           ),
//         ),
//         // leading: Padding(
//         //   padding: EdgeInsets.only(left: 15),
//         //   child: CustomSvg(
//         //     img: AppSvgs.logo,
//         //     width: 10,
//         //     height: 10,
//         //   ),
//         // ),
//         centerTitle: true,
//         title: Text(
//           'Fruit & Vegetables',
//           style: TextStyle(
//               color: AppColors.appBarTitle,
//               fontWeight: FontWeight.bold,
//               fontSize: 18,
//               fontFamily: AppFonts.poppinsRegular),
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(LucideIcons.shoppingBag, color: Colors.black),
//             onPressed: () {},
//           ),
//           IconButton(
//             icon: Icon(LucideIcons.userCircle, color: Colors.black),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Search Bar
//           // CustomSvg(
//           //   img: AppSvgs.banana,
//           //   width: 50,
//           // ),
//           Container(
//               padding: EdgeInsets.all(16),
//               // color: Colors.white,
//               child: CTextField(
//                 hintText: 'Search for product',

//                 // prefixIcon: Icon(Icons.search, color: Colors.grey),
//                 // verticalPadding: 12,
//                 enable: true,
//                 onChanged: (value) {
//                   // Handle search logic here
//                 },
//               )

//               // TextField(
//               //   decoration: InputDecoration(
//               //     hintText: 'SHOP FOR PRODUCT',
//               //     prefixIcon: Icon(Icons.search),
//               //     border: OutlineInputBorder(
//               //       borderRadius: BorderRadius.circular(8),
//               //       borderSide: BorderSide.none,
//               //     ),
//               //     filled: true,
//               //     fillColor: Colors.grey[100],
//               //   ),
//               // ),
//               ),
//           // Category Tabs
//           Container(
//             height: 30,
//             // color: Colors.red,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               padding: EdgeInsets.symmetric(horizontal: 16),
//               itemCount: categories.length,
//               itemBuilder: (context, index) {
//                 final category = categories[index];
//                 final isSelected = category == selectedCategory;
//                 return GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       selectedCategory = category;
//                     });
//                   },
//                   child: Container(
//                     margin: EdgeInsets.only(right: 16),
//                     child: CText(
//                       txt: category,
//                       color: isSelected ? Colors.green : Colors.grey,
//                       weight: isSelected ? FontWeight.bold : FontWeight.normal,
//                     ),
//                     // child: TextButton(
//                     //   onPressed: () {
//                     //     setState(() {
//                     //       selectedCategory = category;
//                     //     });
//                     //   },
//                     //   child: Text(
//                     //     category,
//                     //     style: TextStyle(
//                     //       color: isSelected ? Colors.green : Colors.grey,
//                     //       fontWeight:
//                     //           isSelected ? FontWeight.bold : FontWeight.normal,
//                     //     ),
//                     //   ),
//                     // ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           Column(
//             children: [
//               CarouselSlider.builder(
//                   options: CarouselOptions(
//                     height: 100,
//                     viewportFraction: 0.52, // wider cards
//                     // enlargeCenterPage: true,

//                     // enlargeStrategy: CenterPageEnlargeStrategy.height,
//                     autoPlay: true,
//                     onPageChanged: (index, reason) {
//                       setState(() {
//                         activeIndex = index;
//                       });
//                     },
//                   ),
//                   itemCount: 3,
//                   itemBuilder: (context, index, realIndex) {
//                     return ClipRRect(
//                       borderRadius: BorderRadius.circular(5),
//                       child: Container(
//                           color: Colors.red,
//                           // padding: EdgeInsets.symmetric(horizontal: 10),
//                           // height: 200,
//                           child: Image.asset(AppImages.slider1)),
//                     );
//                   }),
//               SizedBox(
//                 height: 10,
//               ),
//               AnimatedSmoothIndicator(
//                 effect: WormEffect(
//                     dotHeight: 8,
//                     dotWidth: 8,
//                     activeDotColor: const Color.fromARGB(255, 71, 69, 69),
//                     dotColor: const Color.fromARGB(255, 222, 226, 227)),
//                 activeIndex: activeIndex,
//                 count: 3,
//               ),
//             ],
//           ),
//           // Products Grid

//           // Expanded(
//           //   child: Column(
//           //     children: [
//           //       Row(
//           //         children: [
//           //           ProductCard(
//           //             product: products[0],
//           //             onAddToCart: () => widget.onAddToCart(products[0]),
//           //             onTap: () {
//           //               Navigator.push(
//           //                 context,
//           //                 MaterialPageRoute(
//           //                   builder: (context) => ProductDetailScreen(
//           //                     product: products[0],
//           //                     onAddToCart: widget.onAddToCart,
//           //                   ),
//           //                 ),
//           //               );
//           //             },
//           //           ),
//           //           ProductCard(
//           //             product: products[0],
//           //             onAddToCart: () => widget.onAddToCart(products[0]),
//           //             onTap: () {
//           //               Navigator.push(
//           //                 context,
//           //                 MaterialPageRoute(
//           //                   builder: (context) => ProductDetailScreen(
//           //                     product: products[0],
//           //                     onAddToCart: widget.onAddToCart,
//           //                   ),
//           //                 ),
//           //               );
//           //             },
//           //           )
//           //         ],
//           //       )
//           //     ],
//           //   ),
//           // )

//           Expanded(
//             child: LayoutBuilder(
//               builder: (context, constraints) {
//                 // int crossAxisCount = 2;
//                 // if (constraints.maxWidth > 600) {
//                 //   crossAxisCount = 3;
//                 // }
//                 // if (constraints.maxWidth > 900) {
//                 //   crossAxisCount = 4;
//                 // }

//                 return GridView.builder(
//                   padding: EdgeInsets.all(16),
//                   // shrinkWrap: true,
//                   // physics: NeverScrollableScrollPhysics(),
//                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 3,
//                     childAspectRatio: 0.5,
//                     crossAxisSpacing: 16,
//                     mainAxisSpacing: 16,
//                   ),
//                   itemCount: products.length,
//                   itemBuilder: (context, index) {
//                     final product = products[index];
//                     return ProductCard(
//                       product: product,
//                       onAddToCart: () => widget.onAddToCart(product),
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => ProductDetailScreen(
//                               product: product,
//                               onAddToCart: widget.onAddToCart,
//                             ),
//                           ),
//                         );
//                       },
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class ProductListScreen extends StatefulWidget {
  final Function(Product) onAddToCart;

  const ProductListScreen({super.key, required this.onAddToCart});

  @override
  ProductListScreenState createState() => ProductListScreenState();
}

class ProductListScreenState extends State<ProductListScreen> {
  List<String> categories = [
    'All',
    'Deals',
    'Fresh Fruit',
    'Vegetables',
    'Herbs & Lettuce',
    'Dried Fruit'
  ];
  String selectedCategory = 'All';

  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CounterProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 50,
        leading: Padding(
          padding: EdgeInsets.only(left: 15),
          child: Image.asset(AppImages.logo),
        ),
        centerTitle: true,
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
            icon: Icon(LucideIcons.shoppingBag, color: Colors.black),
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
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16).copyWith(bottom: 16),
              child: CTextField(
                hintText: 'Search for product',
                enable: true,
                onChanged: (value) {
                  // Handle search
                },
              ),
            ),

            Container(
              height: 30,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected = category == selectedCategory;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.only(right: 16),
                      child: CText(
                        txt: category,
                        color: isSelected ? Colors.green : Colors.grey,
                        weight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  );
                },
              ),
            ),
            CategoryProductRow(),

            SizedBox(height: 2),
            SizedBox(
              height: 130,
              child: Column(
                children: [
                  CarouselSlider.builder(
                    options: CarouselOptions(
                      height: 100,
                      autoPlayInterval: Duration(seconds: 4),
                      viewportFraction: 0.480,
                      autoPlay: true,
                      onPageChanged: (index, reason) {
                        setState(() {
                          activeIndex = index;
                        });
                      },
                    ),
                    itemCount: 3,
                    itemBuilder: (context, index, realIndex) {

                      
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 1),
                        child: Container(
                          color: Colors.red,
                          child:
                              Image.asset(AppImages.slider1, fit: BoxFit.cover),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 10),
                  AnimatedSmoothIndicator(
                    effect: WormEffect(
                      dotHeight: 8,
                      dotWidth: 8,
                      activeDotColor: Color.fromARGB(255, 71, 69, 69),
                      dotColor: Color.fromARGB(255, 222, 226, 227),
                    ),
                    activeIndex: activeIndex,
                    count: 3,
                  ),
                ],
              ),
            ),
            // SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.5,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    productId: product.id,
                    product: product,
                    index: index,
                    onPressed: () {
                      provider.clicked(product.id);
                    },
                    onAddToCart: () => widget.onAddToCart(product),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(
                            product: product,
                            onAddToCart: widget.onAddToCart,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
