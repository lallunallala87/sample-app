import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  final RxString email = ''.obs;
  final RxString password = ''.obs;
  final Rx<DateTime> dateOfBirth = Rx<DateTime>(DateTime.now());

  final emailController = TextEditingController();
  final passwordController = TextEditingController();


  void validations()  async{
    email.value = emailController.text.isEmpty?"Please enter email":"";
    password.value=passwordController.text.isEmpty?"Please enter password":"";
    
    
  }
  void OnElevatedButtonPressed() {
   validations(); 
  }

}
