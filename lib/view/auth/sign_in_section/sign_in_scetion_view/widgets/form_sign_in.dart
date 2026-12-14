import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:http_task/core/class/status_class.dart';
import 'package:http_task/core/constant/app_color.dart';
import 'package:http_task/core/constant/app_style.dart';
import 'package:http_task/core/helper_function/validator.dart';
import 'package:http_task/core/responsive_ui/app_spacing.dart';
import 'package:http_task/view/auth/sign_in_section/sign_in_scetion_view/widgets/remember_password.dart';
import 'package:http_task/view/auth/sign_in_section/sign_in_section_controller/sign_in_controller.dart';
import 'package:http_task/widgets/custom_button.dart';
import 'package:http_task/widgets/custom_text_field.dart';

class FormSignIn extends StatelessWidget {
  FormSignIn({super.key});
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final SignInController controller = Get.find<SignInController>();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppSpacing.xxl),
          Text("Email Address", style: AppTextStyle.regularHintText),
          SizedBox(height: AppSpacing.sm),
          AppTextField(
            controller: emailController,
            hintText: "Hlo@geeta.co",
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icon(Icons.mail_outline_rounded),
            suffixIcon: Icon(Icons.error_rounded),
            validator: (value) {
              return Validator.emailValidator(value);
            },
          ),
          SizedBox(height: AppSpacing.lg),
          Text("Password", style: AppTextStyle.regularHintText),
          SizedBox(height: AppSpacing.sm),
          AppTextField(
            controller: passwordController,
            hintText: "Enter your password",
            keyboardType: TextInputType.visiblePassword,
            prefixIcon: Icon(Icons.lock_outline_rounded),

            validator: (value) {
              return Validator.passwordValidator(value);
            },
          ),
          RememberPassword(),
          SizedBox(height: AppSpacing.sm),

          GetBuilder<SignInController>(
            builder: (controller) {
              return CustomButton(
                onPressed: () {
                  {
                    if (_formKey.currentState!.validate()) {
                      controller.signIn(
                        email: emailController.text.trim(),
                        password: passwordController.text.toString(),
                      );
                    }
                  }
                },
                text: controller.status == StatusClasses.isLoading
                    ? 'Loading...'
                    : 'LOG IN',
              );
            },
          ),
          SizedBox(height: AppSpacing.md),
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              children: [
                Text('Not registered yet? ', style: AppTextStyle.semismall12),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    'Create an Account',
                    style: AppTextStyle.semismall12.copyWith(
                      color: AppColor.purple,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }
}
