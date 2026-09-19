import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../utils/popups/loaders.dart';

class StudentNumberController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final RxList<String> allStudentNumbers = <String>[].obs;
  final RxString studentNumberError = ''.obs;
  final TextEditingController studentNumberController = TextEditingController();
  final GlobalKey<FormState> studentNumberFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    fetchAllStudentNumbers();
  }

  /// Fetch all student numbers from the "University" collection
  Future<void> fetchAllStudentNumbers() async {
    try {
      final querySnapshot = await _firestore.collection("University").get();
      final numbers = querySnapshot.docs.map((doc) => doc['studentNumber'].toString()).toList();

      if (numbers.isEmpty) {
        _showErrorSnackBar('No university student number found.');
        setStudentNumberError("No university student number found.");
        return;
      }

      allStudentNumbers.assignAll(numbers);
      clearErrors();
    } catch (e) {
      _handleException(e);
      _showErrorSnackBar('Failed to fetch university students numbers.');
    }
  }

  /// Validate if the entered student number exists in the "University" collection
  Future<bool> validateStudentNumber(String studentNumber) async {
    if (allStudentNumbers.contains(studentNumber)) {
      clearErrors();
      return true;
    } else {
      _showErrorSnackBar('university student number does not exist.');
      setStudentNumberError('university student number does not exist.');
      return false;
    }
  }

  /// Set an error message for the student number field
  void setStudentNumberError(String error) {
    studentNumberError.value = error;
  }

  /// Clear the errors for the student number field
  void clearErrors() {
    studentNumberError.value = '';
  }

  /// Exception handler, customize to handle specific exceptions
  void _handleException(Object e) {
    print('Error: $e');
  }

  /// Show an error snackbar with a specific message
  void _showErrorSnackBar(String message) {
    TLoaders.errorSnackBar(
      title: 'Error',
      message: message,
    );
  }
}