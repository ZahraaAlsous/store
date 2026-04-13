import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/auth/b_logic_layer/auth_controller.dart';
import 'package:class_2026_2_3/features/auth/presentation_layer/screens/login_page.dart';
import 'package:class_2026_2_3/features/cart/presentation_layer/screen/cart_page.dart';
import 'package:class_2026_2_3/features/category/present/screens/category_page.dart';
import 'package:class_2026_2_3/features/favorit/presentation/screens/favorit_page.dart';
import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:class_2026_2_3/features/product/present/product_page.dart';
import 'package:class_2026_2_3/features/profile/b_layer/user_controller.dart';
import 'package:class_2026_2_3/features/profile/presentation_layar/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SuperHomePage extends StatefulWidget {
  SuperHomePage({super.key});

  @override
  State<SuperHomePage> createState() => _SuperHomePageState();
}

class _SuperHomePageState extends State<SuperHomePage> {
  // ProductController productController = Get.put(ProductController());
  // final ProductController productController = Get.find();
  AuthController authController = Get.put(AuthController());
  UserController userController = Get.put(UserController());
  int selectedIndex = 0;

  List<Widget> pages = [
    CategoryPage(),
    FavoritPage(),
    CartPage(),
    ProductPage(),
    ProfilePage(),
  ];
  List<String> pageTitle = [
    "Categories",
    "Favorite",
    "Cart",
    "Products",
    "Profile",
  ];

  @override
  void initState() {
    // TODO: implement initState
    userController.viewUser((e) {
      Get.snackbar("title", e);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: (){
          authController.logout();
          Get.to(LoginPage());
        }, icon: Icon(Icons.logout))],
        backgroundColor: ThemeColor.primaryColor,
        foregroundColor: ThemeColor.secondaryColor,
        centerTitle: true,
        title: Text(pageTitle[selectedIndex]),
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            selectedIndex = value;
          });
          // if (value == 1) {
          //   productController.showFavorit((e) {
          //     Get.snackbar("Message", e);
          //   });
          // }
        },

        destinations: [
          NavigationDestination(
            icon: Icon(Icons.category, color: ThemeColor.primaryColor),
            label: "Category",
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite, color: ThemeColor.primaryColor),
            label: "Favorite",
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart, color: ThemeColor.primaryColor),
            label: "Cart",
          ),
          NavigationDestination(
            icon: Icon(Icons.store, color: ThemeColor.primaryColor),
            label: "Products",
          ),
          NavigationDestination(
            icon: Icon(Icons.person, color: ThemeColor.primaryColor),
            label: "profile",
          ),
        ],
      ),
    );
  }
}
