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
  RxString totalAfterCoupon = "".obs;
  RxBool showTextFormFieldCoupon = false.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    AllProductsInCart((error) {
      log("Error loading CARTS: $error");
    });
  }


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
        await cartService.store(
          newCart.product.id,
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


  void cleanCart() {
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

  CouponModel? foundCoupon;
  void findCoupon() {
    for (var element in coupons) {
      if (element.code == inputCodeCoupon.value) {
        foundCoupon = element;
      }
    }
    if (foundCoupon == null) {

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
    List<CartModel> products =[];
    try {
      products = await cartService.AllProductsInCart();
      cartProducts.value = products.where((e) => e.num > 0).toList();

      isLoading.value = false;
    } catch (e) {
      onError(e.toString());
      isLoading.value = false;
    }
  }
}




// https://www.figma.com/design/ncqkgtDLL6UHqWCKyE2MAG/Login-Register-UI-Design--Community-?node-id=0-1&p=f&t=3KbCgpySxkWioifp-0