import 'dart:developer';

import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppTitleWidget extends StatelessWidget {
  String title;
  bool seeIcon;
  ProductController productController = Get.put(ProductController());
  AppTitleWidget({super.key, required this.title, required this.seeIcon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: 50,
              alignment: AlignmentGeometry.center,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    ThemeColor.secondaryColor,
                    ThemeColor.primaryColor,
                    ThemeColor.secondaryColor,
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: ThemeColor.secondaryColor,
                ),
              ),
            ),
            if (seeIcon)
              IconButton(
                onPressed: () {
                  // productController.isSort.value =
                  //     !productController.isSort.value;
                  // productController.isSort.value =
                  //     !productController.isSort.value;
                  productController.getProducts(order: "asc", order_by: "price");
                  log("sort");
                },
                icon: Icon(Icons.sort, color: ThemeColor.thirdColor),
              ),
          ],
        ),

        SizedBox(height: 5),
      ],
    );
  }
}
