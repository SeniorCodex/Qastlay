import 'package:get/get.dart';
import '../../../utils/popups/loaders.dart';
import '../models/cart_model.dart';
import '../models/product_model.dart';

class CartController extends GetxController {
  var cartItems = <CartItemModel>[].obs;

  void addToCart(ProductModel product) {
    var index = cartItems.indexWhere((item) => item.product.id == product.id);

    // Calculate the total quantity of all items currently in the cart
    int totalQuantity = cartItems.fold(0, (sum, item) => sum + item.quantity);

    if (index == -1) {
      // Check if cart items are less than 3 and total quantity does not exceed 3 before adding
      if (cartItems.length >= 3 || totalQuantity >= 3) {
        TLoaders.warningSnackBar(
          snackPosition: SnackPosition.TOP,
          title: 'Cart Limit Reached',
          message: 'You have reached the maximum number of items or total quantity allowed in the cart',
        );
      } else {
        // cartItems.add(CartItemModel(product: product));
        TLoaders.successSnackBar(
          title: 'Added to Cart',
          message: '${product.name} added to your cart!',
        );
      }
    } else {
      // If the product already exists in the cart, check if adding one more exceeds the total quantity limit
      if (totalQuantity + 1 > 3) {
        TLoaders.warningSnackBar(
          title: 'Quantity Limit Reached',
          message: 'You can only have a total quantity of 3 in your cart!',
        );
      } else {
        // If within limit, increase its quantity
        cartItems[index].quantity++;
        cartItems.refresh();
        TLoaders.successSnackBar(
          title: 'Updated Cart',
          message: 'Updated the quantity of ${product.name} in your cart!',
        );
      }
    }

    update();
  }
}