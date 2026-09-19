import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:qastlay/data/repositories/authentication/repositories_authentication.dart';
import 'package:qastlay/features/authentication/screens/login/login.dart';
import 'package:qastlay/features/personalization/controllers/user_controller.dart';
import 'package:qastlay/utils/constants/image_strings.dart';
import 'package:qastlay/utils/network/network.dart';
import 'package:qastlay/utils/popups/full_screen_loader.dart';
import 'package:qastlay/utils/popups/loaders.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Import FirebaseAuth

class LoginController extends GetxController {
  /// Variables
  final rememberMe = false.obs;
  final hidePassword = false.obs;
  final localStorage = GetStorage();
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final userController = Get.put(UserController());

  @override
  void onInit() {
    email.text = localStorage.read('REMEMBER_ME_EMAIL') ?? '';
    password.text = localStorage.read('REMEMBER_ME_PASSWORD') ?? '';
    super.onInit();
  }

  /// Email & Password SignIn
  Future<void> emailAndPasswordSignIn() async {
    try {
      // Start Loading
      TFullScreenLoader.openLoadingDialog(
          'Logging you in...', CustomImages.docerAnimation);

      // Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }

      // Form Validation
      if (!loginFormKey.currentState!.validate()) {
        TFullScreenLoader.stopLoading();
        return;
      }

      // Save Data if Remember Me is selected
      if (rememberMe.value) {
        localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
        localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
      }

      // Login user using Email & Password Authentication
      final userCredentials = await AuthenticationRepository.instance
          .loginWithEmailAndPassword(email.text.trim(), password.text.trim());

      // Remove Loader
      TFullScreenLoader.stopLoading();

      // Redirect
      AuthenticationRepository.instance.screenRedirect();
    } on FirebaseAuthException catch (e) {
      // Handle Firebase-specific errors
      TFullScreenLoader.stopLoading();
      if (e.code == 'user-not-found') {
        TLoaders.errorSnackBar(title: 'Oh Snap', message: 'No user found for that email.');
      } else if (e.code == 'wrong-password') {
        TLoaders.errorSnackBar(title: 'Oh Snap', message: 'Wrong password provided.');
      } else {
        TLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
      }

      // Return user to LoginScreen if login fails
      Get.off(() => const LoginScreen());
    } catch (e) {
      // Handle other errors
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());

      // Return user to LoginScreen if login fails
      Get.off(() => const LoginScreen());
    }
  }

  /// -- Google SignIn Authentication
  Future<void> googleSignIn() async {
    try {
      // Start Loading
      TFullScreenLoader.openLoadingDialog(
          'Logging in...', CustomImages.docerAnimation);
      // Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        TFullScreenLoader.stopLoading();
        return;
      }
      // Google Authentication
      final userCredentials =
      await AuthenticationRepository.instance.signInWithGoogle();

      // Save user record
      await userController.saveUserRecord(userCredentials);
      // Remove loader
      TFullScreenLoader.stopLoading();
      // Redirect
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      // Remove loader
      TFullScreenLoader.stopLoading();
      TLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());

      // Return user to LoginScreen if login fails
      Get.off(() => const LoginScreen());
    }
  }
}