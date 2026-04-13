import 'dart:developer';
import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/cart/b_logic/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartPage extends StatefulWidget {
  CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  CartController cartController = Get.put(CartController());

  @override
  void initState() {
    cartController.AllProductsInCart((e) {
      Get.snackbar("message", e);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(() {
              if (cartController.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              if (cartController.cartProducts.isEmpty) {
                return Center(
                  child: Text("I wish you a pleasant shopping trip"),
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: cartController.cartProducts.length,
                itemBuilder: (context, index) {
                  final cart = cartController.cartProducts[index];

                  return Column(
                    children: [
                      Container(
                        height: 100,
                        width: MediaQuery.of(context).size.width,
                        color: Colors.grey.shade300,
                        child: Row(
                          children: [
                            Image.network(
                              cart.product.img!,
                              width: 80,
                              fit: BoxFit.cover,
                            ),

                            SizedBox(width: 10),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(cart.product.name!),
                                  Text("Price: ${cart.product.price} \$"),

                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          cartController.addToCart(
                                            cart.product,
                                            () {},
                                            (e) {},
                                          );
                                        },
                                        icon: Icon(Icons.add),
                                      ),

                                      Text(cart.num.toString()),

                                      IconButton(
                                        onPressed: () {
                                          cartController.lessToCart(
                                            cart.product,
                                          );
                                        },
                                        icon: Icon(Icons.remove),
                                      ),
                                    ],
                                  ),
                                
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      Text("Total: ${cart.totalPriceForItem} \$"),
                    ],
                  );
                },
              );
            }),
            Obx(() {
              if (cartController.cartProducts.isNotEmpty) {
                return Container(
                  alignment: Alignment.center,
                  width: MediaQuery.of(context).size.width,
                  height: 40,
                  decoration: BoxDecoration(color: ThemeColor.primaryColor),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total price " +
                            cartController.totalPrice().toString() +
                            "\$",
                        style: TextStyle(
                          color: ThemeColor.secondaryColor,
                          decoration: cartController.totalAfterCoupon.isNotEmpty
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),

                      ElevatedButton(
                        onPressed: () {
                          // cartController.showTextFormFieldCoupon.value =
                          //     !cartController.showTextFormFieldCoupon.value;
                          // if (cartController.showTextFormFieldCoupon.value ==
                          //     false) {
                          //   cartController.couponReset();
                          // }
                          cartController.showCouponInputAndReset();
                        },
                        child: Text("Coupon"),
                      ),
                    ],
                  ),
                );
              }
              return SizedBox();
            }),
            // Obx(() =>
            //   // if (cartController.inputCodeCopon != "")
            //     Container(
            //       alignment: Alignment.center,
            //       width: MediaQuery.of(context).size.width,
            //       height: 30,
            //       decoration: BoxDecoration(color: ThemeColor.primaryColor),
            //       child: Text(
            //         cartController.totalAfterCopon.toString() + "\$",
            //         style: TextStyle(color: ThemeColor.secondaryColor),
            //       ),
            //     )
            // ),
            Obx(() {
              if (cartController.totalAfterCoupon.isNotEmpty &&
                  cartController.cartProducts.isNotEmpty) {
                return Container(
                  alignment: Alignment.center,
                  width: MediaQuery.of(context).size.width,
                  height: 30,
                  decoration: BoxDecoration(color: ThemeColor.primaryColor),
                  child: Text(
                    "Total price after discount " +
                        cartController.totalAfterCoupon!.value +
                        "\$",
                    style: TextStyle(color: ThemeColor.secondaryColor),
                  ),
                );
              } else {
                // return Text(cartController.couponMesaage.value);
                return SizedBox();
              }
            }),
            Obx(() {
              if (cartController.showTextFormFieldCoupon.value) {
                return SizedBox(
                  width: MediaQuery.of(context).size.width * 0.75,
                  child: TextFormField(
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Enter Coupon code",
                      hintText: "Coupon code",
                    ),
                    onFieldSubmitted: (value) {
                      cartController.inputCodeCoupon.value = value;
                      // cartController.totalPriceCopon();
                      cartController.couponReset();
                      cartController.findCoupon();
                      log("coupon input");
                    },
                  ),
                );
              }
              return SizedBox();
            }),
            Obx(() {
              if (cartController.cartProducts.isNotEmpty) {
                return ElevatedButton(
                  onPressed: () {
                    cartController.cleanCart();
                    cartController.showTextFormFieldCoupon.value = false;
                  },
                  child: Text("Clean Cart"),
                );
              }
              return SizedBox();
            }),

            // ElevatedButton(
            //   onPressed: () {
            //     Navigator.of(
            //       context,
            //     ).push(MaterialPageRoute(builder: (context) => ProductPage()));
            //   },
            //   child: Text("go to Product"),
            // ),
          ],
        ),
      ),
    );
  }
}
