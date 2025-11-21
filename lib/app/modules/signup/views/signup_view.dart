import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  SignupView({super.key});
  final controller = Get.put(SignupController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SignupView'), centerTitle: true),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Obx(() {
                  return Column(
                    spacing: 10,
                    children: [
                      TextField(
                        controller: controller.emailController,
                        onChanged: (value) => controller.email.value.isNotEmpty
                            ? controller.email.value = ""
                            : null,
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "Email",
                          labelText: "Email",
                          errorText: controller.email.value.isEmpty
                              ? null
                              : controller.email.value,
                        ),
                      ),
                      TextField(
                        controller: controller.passwordController,
                        onChanged: (value) =>
                            controller.password.value.isNotEmpty
                            ? controller.password.value = ""
                            : null,
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "password",
                          labelText: "password",
                          errorText: controller.password.value.isEmpty
                              ? null
                              : controller.password.value,
                        ),
                      ),
                      TextField(
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "Enter date of birth",
                          labelText: "DOB",
                        ),
                      ),
                    ],
                  );
                }),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: controller.OnElevatedButtonPressed,
                  child: Text("Saved"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
