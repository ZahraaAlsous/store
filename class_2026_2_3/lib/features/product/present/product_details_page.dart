import 'package:class_2026_2_3/features/product/b_locic_layar/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetailsPage extends StatefulWidget {
  final int productId;

  const ProductDetailsPage({super.key, required this.productId});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  final ProductController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.showProduct(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoadingDetails.value) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      final product = controller.selectedProduct.value;

      if (product == null) {
        return const Scaffold(body: Center(child: Text("Product not found")));
      }

      return Scaffold(
        appBar: AppBar(title: Text(product.name)),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.img),
            // Text(product.description!),
            Text("Description : "),
            product.description != null
            ?Text(product.description!) : SizedBox(),
            Text(product.price.toString()),
          ],
        ),
      );
    });
  }
}
