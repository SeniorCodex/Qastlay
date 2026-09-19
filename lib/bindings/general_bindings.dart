import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:qastlay/utils/network/network.dart';
import '../data/repositories/authentication/repositories_authentication.dart';
import '../data/repositories/bankAccount/bankaccount_repository.dart';
import '../data/repositories/cart/cart_repository.dart';
import '../data/repositories/order/order_repository.dart';
import '../data/repositories/product/product_repository.dart';
import '../data/repositories/user/user_repositories.dart';
import '../features/personalization/controllers/address_controller.dart';
import '../features/shop/controllers/bank_account_controller.dart';
import '../features/shop/controllers/cart_controller.dart';
import '../features/shop/controllers/checkout_controller.dart';
import '../features/shop/controllers/favourite_controller.dart';
import '../features/shop/controllers/home_controller.dart';
import '../features/shop/controllers/notification_controller.dart';
import '../features/shop/controllers/order_controller.dart';
import '../features/shop/models/home_view_model.dart';

class GeneralBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    await GetStorage.init();

    // Initialize services
    Get.put(NetworkManager());

    // Immediate initialization for repositories
    Get.put<BankAccountRepository>(BankAccountRepository());
    Get.put<OrderRepository>(OrderRepository());
    Get.put<ProductRepository>(ProductRepository()); // ProductRepository needed before HomeViewModel
    Get.put<CartRepository>(CartRepository());
    Get.put<UserRepository>(UserRepository());
    Get.put<AuthenticationRepository>(AuthenticationRepository());

    // Initialize HomeViewModel and HomeController
    Get.put<HomeViewModel>(HomeViewModel());
    Get.put<HomeController>(HomeController());

    // Initialize other controllers
    Get.put<OrderController>(OrderController());
    Get.put<AddressController>(AddressController());
    Get.put<CartController>(CartController());
    Get.put<BankAccountController>(BankAccountController());
    Get.put<CheckoutController>(CheckoutController());
    Get.put(NotificationController());
    // Get.put<FavouriteController>(FavouriteController());
  }
}



// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:qastlay/utils/network/network.dart';
// import '../data/repositories/authentication/repositories_authentication.dart';
// import '../data/repositories/bankAccount/bankaccount_repository.dart';
// import '../data/repositories/cart/cart_repository.dart';
// import '../data/repositories/order/order_repository.dart';
// import '../data/repositories/product/product_repository.dart';
// import '../data/repositories/user/user_repositories.dart';
// import '../features/personalization/controllers/address_controller.dart';
// import '../features/shop/controllers/bank_account_controller.dart';
// import '../features/shop/controllers/cart_controller.dart';
// import '../features/shop/controllers/checkout_controller.dart';
// import '../features/shop/controllers/favourite_controller.dart';
// import '../features/shop/controllers/home_controller.dart';
// import '../features/shop/controllers/order_controller.dart';
// import '../features/shop/models/home_view_model.dart';
//
// class GeneralBindings extends Bindings {
//   @override
//
//   Future<void> dependencies() async {
//     await GetStorage.init();
//     // Put (initialize immediately at the time of `Get.put()` call)
//     Get.put(NetworkManager());
//     Get.lazyPut(() => BankAccountRepository()); // Initialize BankAccountRepository with lazyPut
//     Get.put(ProductRepository()); // Ensure this runs before HomeViewModel
//     Get.put(CartRepository());
//     // Other repositories and controllers
//     Get.put(UserRepository());
//     Get.put(HomeViewModel()); // Ensure after ProductRepository
//     Get.put(HomeController());
//     Get.put(OrderController()); // Ensure this line exists
//     // Get.put(FavouritesController());
//     Get.put(AuthenticationRepository());
//     Get.put(AddressController());
//     Get.put(CartController());
//     Get.put(BankAccountController()); // Ensure BankAccountController is initialized
//     Get.put(CheckoutController());
//     Get.lazyPut(() =>OrderRepository());
//
//     // Inject the CartController with the user instance.
//     // Get.put(CartController(user: user));
//     // Get.put(CartController());
//
//   }
// }