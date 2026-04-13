import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/category/b_logic_layer/category_controller.dart';
import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardCategoryWidget extends StatelessWidget {
  // int index;
  String categoryName;
  String categoryImg;
  void Function()? onTap;
  ProductController productController = Get.put(ProductController());
  CategoryController categoryController = Get.put(CategoryController());
  CardCategoryWidget({super.key, required this.categoryImg, required this.categoryName, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap
      // () {
      //   productController.selectedCategoryId?.value =
      //       categoryController.categories[index].id;
      // }
      ,
      child: Container(
        padding: EdgeInsetsGeometry.all(10),
        margin: EdgeInsetsGeometry.symmetric(horizontal: 8),
        width: 150,
        decoration: BoxDecoration(
          color: ThemeColor.thirdColor.withOpacity(0.3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              // edit
              // width: 80,
              // height: 80,
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                image: DecorationImage(
                  // image: AssetImage(categoryController.categories[index].img!),
                  image: NetworkImage(categoryImg),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Text(
              // categoryController.categories[index].name,
              categoryName,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: ThemeColor.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
