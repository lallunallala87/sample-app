import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:signin_signup/app/routes/app_pages.dart';

class HomeController extends GetxController {
  final RxString email = ''.obs;
  final RxString password = ''.obs;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void validations()  async{
    email.value = emailController.text.isEmpty?"Please enter email":"";
    password.value=passwordController.text.isEmpty?"Please enter password":"";
    
    
  }
  void OnElevatedButtonPressed() {
   validations(); 
  }
  void onTextButtonPressed() {
    Get.toNamed(Routes.SIGNUP);
  }
}
