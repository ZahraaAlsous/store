import 'dart:developer';

import 'package:class_2026_2_3/core/theme.dart';
import 'package:class_2026_2_3/features/cart/data_layar/models/cart_model.dart';
import 'package:class_2026_2_3/features/cart/data_layar/models/copon_model.dart';
import 'package:class_2026_2_3/features/cart/data_layar/source/cart_service.dart';
import 'package:class_2026_2_3/features/product/data_layar/models/product_model.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  CartService cartService = CartService();
  RxList<CartModel> cartProducts = <CartModel>[].obs;
  List<CouponModel> coupons = <CouponModel>[
    CouponModel(id: 1, type: "percent", discount: 50, code: "zahraa"),
    CouponModel(id: 2, type: "value", discount: 2000, code: "123"),
  ];
  RxString inputCodeCoupon = "".obs;
  // RxInt totalAfterCopon = 0.obs;
  // Rx<int?> totalAfterCopon = (null).obs;
  //  RxInt totalAfterCopon = Rx<int?>(null);
  RxString totalAfterCoupon = "".obs;
  // RxString couponMesaage = "".obs;
  RxBool showTextFormFieldCoupon = false.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    AllProductsInCart((error) {
      log("Error loading CARTS: $error");
    });
  }

  // void addToCart(
  //   ProductModel product,
  //   void Function() onSuccess,
  //   void Function(String e) onError,
  // ) async {
  //   try {
  //     // bool productExists = cartProducts.where((p) => p.product.id == product.id).isEmpty;
  //     bool productExists = cartProducts.any((item) => item.product.id == product.id);
  //     if (cartProducts.isEmpty ||
  //         cartProducts.where((p) => p.product.id == product.id).isEmpty) {
  //       CartModel cart = CartModel(
  //         num: 1,
  //         product: product,
  //         totalPriceForItem: product.price,
  //       );
  //       cartProducts.add(cart);
  //       cartProducts.refresh();
  //       // down new
  //       // edit category paramitars
  //       await cartService.store(
  //         cart.product.id,
  //         cart.product.category.id,
  //         cart.num,
  //       );
  //     } else {
  //       cartProducts.firstWhere((e) => e.product.id == product.id).num++;
  //       cartProducts
  //               .firstWhere((e) => e.product.id == product.id)
  //               .totalPriceForItem =
  //           cartProducts.firstWhere((e) => e.product.id == product.id).num *
  //           product.price;
  //       cartProducts.refresh();
  //       // down new
  //       // edit category paramitars
  //       await cartService.store(
  //         cart.product.id,
  //         cart.product.category.id,
  //         cart.num,
  //       );
  //     }

  //     if (inputCodeCoupon != "") {
  //       totalPriceAfterDiscount();
  //     }
  //     onSuccess();
  //   } catch (e) {
  //     onError(e.toString());
  //   }
  // }

  void addToCart(
    ProductModel product,
    void Function() onSuccess,
    void Function(String e) onError,
  ) async {
    try {
      // bool productExists = cartProducts.where((p) => p.product.id == product.id).isEmpty;
      bool productExists = cartProducts.any(
        (item) => item.product.id == product.id,
      );
      if (!productExists) {
        CartModel newCart = CartModel(
          num: 1,
          product: product,
          totalPriceForItem: product.price,
        );
        cartProducts.add(newCart);
        cartProducts.refresh();
        // down new
        // edit category paramitars
        await cartService.store(
          newCart.product.id,
          // newCart.product.category.id,
          newCart.num,
        );
      } else {
        CartModel existingCart = cartProducts.firstWhere(
          (item) => item.product.id == product.id,
        );
        existingCart.num++;
        existingCart.totalPriceForItem = existingCart.num * product.price;
        cartProducts.refresh();
        // down new
        // edit category paramitars
        await cartService.store(
          existingCart.product.id,
          // existingCart.product.category.id,
          existingCart.num,
        );
      }

      if (inputCodeCoupon != "") {
        totalPriceAfterDiscount();
      }
      onSuccess();
    } catch (e) {
      onError(e.toString());
    }
  }

  void lessToCart(ProductModel product) async{
    CartModel cart = cartProducts.firstWhere((e) => e.product.id == product.id);
    if (cartProducts.isNotEmpty) {
      // if (cartProducts.firstWhere((e) => e.product.id == product.id).num == 1) {
      if (cart.num == 1) {
        cartProducts.removeWhere((e) => e.product.id == product.id);
        cartProducts.refresh();
      } else {
        // cartProducts.firstWhere((e) => e.product.id == product.id).num--;
        cart.num--;
        cart.totalPriceForItem = cart.totalPriceForItem! - cart.product.price;
        cartProducts.refresh();
      }
          cart.num--;
     await cartService.store(cart.product.id, cart.num);
     cartProducts.refresh();

      if (inputCodeCoupon != "") {
        totalPriceAfterDiscount();
      }
    }
  }

  // void lessToCart(ProductModel product) async{
  //   CartModel cart = cartProducts.firstWhere((e) => e.product.id == product.id);
  //   cart.num--;
  //    await cartService.store(cart.product.id, cart.num);
  //    cartProducts.refresh();
  // }

  void cleanCart() {
    // total = 0;
    // totalAfterCopon.value = 0;
    cartProducts.clear();
    cartProducts.refresh();
    couponReset();
  }

  int totalPrice() {
    int total = 0;
    for (var element in cartProducts) {
      total += element.totalPriceForItem ?? 0;
    }
    return total;
  }

  // int totalPriceCopon() {
  //   // CoponModel? copon;
  //   String type = "";
  //   int descount = 0;
  //   // log(inputCodeCopon.value);
  //   for (var element in copons) {
  //     if (element.code == inputCodeCopon.value) {
  //       // copon = element;
  //       type = element.type;
  //       descount = element.descount.toInt();
  //       break;
  //     }
  //   }
  //   if (inputCodeCopon.value.trim().isNotEmpty && type == "") {
  //     totalAfterCopon.value = totalPrice();
  //     Get.snackbar(
  //       "كوبون غير صالح",
  //       "كود الخصم غير صحيح",
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //     );
  //     return totalAfterCopon.value;
  //   }
  //   log("descount " + descount.toString());
  //   log("type " + type);

  //   if (type == "value") {
  //     // totalAfterCopon = totalPrice() - copon.descount.toInt();
  //     totalAfterCopon.value = totalPrice() - descount.toInt();
  //   } else {
  //     totalAfterCopon.value =
  //         // totalPrice() - (totalPrice() * copon.descount.toInt() / 100).toInt();
  //         totalPrice() - (totalPrice() * descount.toInt() / 100).toInt();
  //   }

  //   return totalAfterCopon.value;
  // }

  CouponModel? foundCoupon;
  void findCoupon() {
    for (var element in coupons) {
      if (element.code == inputCodeCoupon.value) {
        foundCoupon = element;
      }
    }
    if (foundCoupon == null) {
      // couponMesaage.value = "Not valid code";

      Get.snackbar(
        "message",
        "Not valid code",
        backgroundColor: ThemeColor.dangerous.withOpacity(0.5),
        colorText: ThemeColor.secondaryColor,
      );
    } else {
      totalPriceAfterDiscount();
    }
  }

  void totalPriceAfterDiscount() {
    if (foundCoupon!.type == "value") {
      discountValue();
    } else {
      discountPercent();
    }
  }

  void discountValue() {
    // if (totalAfterCopon.value[0] == "-") {
    //   totalAfterCopon.value = "0";
    // }
    if (totalPrice() > foundCoupon!.discount) {
      totalAfterCoupon.value = (totalPrice() - foundCoupon!.discount.toInt())
          .toString();
    } else {
      Get.snackbar(
        "message",
        "you should buy more",
        backgroundColor: ThemeColor.dangerous.withOpacity(0.5),
        colorText: ThemeColor.secondaryColor,
      );
      totalAfterCoupon.value = "";
      showCouponInputAndReset();
    }
  }

  void discountPercent() {
    totalAfterCoupon.value =
        // totalPrice() - (totalPrice() * foundCoupon.descount.toInt() / 100)
        (totalPrice() -
                (totalPrice() * foundCoupon!.discount.toInt() / 100).toInt())
            .toString();
  }

  void couponReset() {
    totalAfterCoupon.value = "";
    // couponMesaage.value = "";
  }

  void showCouponInputAndReset() {
    showTextFormFieldCoupon.value = !showTextFormFieldCoupon.value;
    if (cartProducts.isEmpty) {
      showTextFormFieldCoupon.value == false;
    }
    if (showTextFormFieldCoupon.value == false) {
      couponReset();
    }
  }

  // ====================================

  Future<void> AllProductsInCart(void Function(String e) onError) async {
    isLoading.value = true;
    try {
      cartProducts.value = await cartService.AllProductsInCart();
      isLoading.value = false;
    } catch (e) {
      onError(e.toString());
      isLoading.value = false;
    }
  }
}




// https://www.figma.com/design/ncqkgtDLL6UHqWCKyE2MAG/Login-Register-UI-Design--Community-?node-id=0-1&p=f&t=3KbCgpySxkWioifp-0