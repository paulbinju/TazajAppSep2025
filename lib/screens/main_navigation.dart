import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tazaj/cubits/home_provider.dart';
import 'package:tazaj/screens/product_detail_screen.dart';
import 'package:tazaj/utils/app_svgs.dart';
import 'package:tazaj/widgets/svg_picture.dart';

import '../entities/product.dart';
import '../utils/app_colors.dart';
import '../widgets/listinpage_bottom_bar.dart';
import 'products_list_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  MainNavigationState createState() => MainNavigationState();
}

class MainNavigationState extends State<MainNavigation> with TickerProviderStateMixin {
  static List<CartItem> cartItems = [];
  late List<AnimationController> _animationControllers;
  late List<Animation<double>> _scaleAnimations;

  void _addToCart(Product product) {
    setState(() {
      final existingIndex =
          cartItems.indexWhere((item) => item.product.name == product.name);
      if (existingIndex >= 0) {
        cartItems[existingIndex].quantity++;
      } else {
        cartItems.add(CartItem(product: product, quantity: 1));
      }
    });
  }

  int _currentIndex = 0;
  List<Widget> _pages = [];
  
  @override
  void initState() {
    super.initState();

    // Initialize animation controllers for each tab
    _animationControllers = List.generate(4, (index) => 
      AnimationController(
        duration: Duration(milliseconds: 150),
        vsync: this,
      )
    );

    // Initialize scale animations
    _scaleAnimations = _animationControllers.map((controller) =>
      Tween<double>(begin: 1.0, end: 0.8).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeInOut)
      )
    ).toList();

    _pages = [
      ProductListScreen(
        onAddToCart: (product) {
          _addToCart(product);
        },
      ),
      ProductListScreen(
        onAddToCart: (product) {
          _addToCart(product);
        },
      ),
      ProductListScreen(
        onAddToCart: (product) {
          _addToCart(product);
        },
      ),
      ProductListScreen(
        onAddToCart: (product) {
          _addToCart(product);
        },
      ),
    ];
  }

  @override
  void dispose() {
    for (var controller in _animationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onTabTapped(int index) {
    // Animate the tapped icon
    _animationControllers[index].forward().then((_) {
      _animationControllers[index].reverse();
    });
    
    // If profile tab (nav4) is tapped, navigate to login
    if (index == 3) {
      Navigator.pushNamed(context, '/login');
      return;
    }
    
    setState(() {
      _currentIndex = index;
    });
  }

  void updateCartQuantity(int index, int quantity) {
    setState(() {
      if (quantity <= 0) {
        cartItems.removeAt(index);
      } else {
        cartItems[index].quantity = quantity;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CounterProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.productCardBg.withOpacity(0.3),
              offset: Offset(0, -3),
              blurRadius: 1,
            ),
          ],
        ),
        child: provider.isShow
            ? ListinpageBottomBar()
            : BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                currentIndex: _currentIndex,
                onTap: _onTabTapped,
                backgroundColor: AppColors.productCardBg,
                showSelectedLabels: false,
                showUnselectedLabels: false,
                elevation: 10,
                items: [
                  BottomNavigationBarItem(
                    icon: AnimatedBuilder(
                      animation: _scaleAnimations[0],
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _scaleAnimations[0].value,
                          child: CustomSvg(img: AppSvgs.nav1),
                        );
                      },
                    ),
                    label: "",
                  ),
                  BottomNavigationBarItem(
                    icon: AnimatedBuilder(
                      animation: _scaleAnimations[1],
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _scaleAnimations[1].value,
                          child: CustomSvg(img: AppSvgs.nav2),
                        );
                      },
                    ),
                    label: "",
                  ),
                  BottomNavigationBarItem(
                    icon: AnimatedBuilder(
                      animation: _scaleAnimations[2],
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _scaleAnimations[2].value,
                          child: CustomSvg(img: AppSvgs.nav3),
                        );
                      },
                    ),
                    label: "",
                  ),
                  BottomNavigationBarItem(
                    icon: AnimatedBuilder(
                      animation: _scaleAnimations[3],
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _scaleAnimations[3].value,
                          child: CustomSvg(img: AppSvgs.nav4),
                        );
                      },
                    ),
                    label: "",
                  ),
                ],
              ),
      ),
    );
  }
}
