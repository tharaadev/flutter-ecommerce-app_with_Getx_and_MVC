import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:http_task/core/constant/app_style.dart';
import 'package:http_task/core/helper_function/validator.dart';
import 'package:http_task/core/responsive_ui/app_spacing.dart';
import 'package:http_task/view/auth/register_section/register_section_controller/reigster_controoler.dart';
import 'package:http_task/widgets/custom_button.dart';
import 'package:http_task/widgets/custom_text_field.dart';
import 'package:image_picker/image_picker.dart';

class FormRegister extends StatelessWidget {
  FormRegister({super.key});

  final RegisterController controller = Get.find<RegisterController>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppSpacing.xxl),

          // Full Name
          Text('Full Name', style: AppTextStyle.regularHintText),
          SizedBox(height: AppSpacing.sm),

          AppTextField(
            controller: controller.nameController,
            hintText: 'Your Full Name',
            keyboardType: TextInputType.name,
            prefixIcon: const Icon(Icons.person_2_outlined),
            validator: (value) => Validator.nameValidator(value)?.toString(),
          ),

          SizedBox(height: AppSpacing.lg),

          // Email
          Text('Email Address', style: AppTextStyle.regularHintText),
          SizedBox(height: AppSpacing.sm),

          AppTextField(
            controller: controller.emailController,
            hintText: 'Hlo@geeta.co',
            keyboardType: TextInputType.emailAddress,
            prefixIcon: const Icon(Icons.mail_outline_rounded),
            validator: (value) => Validator.emailValidator(value)?.toString(),
          ),

          SizedBox(height: AppSpacing.lg),

          // Password
          Text('Password', style: AppTextStyle.regularHintText),
          SizedBox(height: AppSpacing.sm),

          AppTextField(
            controller: controller.passwordController,
            hintText: 'Enter your password',
            keyboardType: TextInputType.visiblePassword,
            prefixIcon: const Icon(Icons.lock_outline_rounded),
            validator: (value) =>
                Validator.passwordValidator(value)?.toString(),
          ),

          SizedBox(height: AppSpacing.lg),

          // Commercial Name
          Text('Commercial Name', style: AppTextStyle.regularHintText),
          SizedBox(height: AppSpacing.sm),

          AppTextField(
            controller: controller.commercialNameController,
            hintText: 'Enter your commercial name',
            keyboardType: TextInputType.text,
            prefixIcon: const Icon(Icons.store_outlined),
            validator: (value) => Validator.nameValidator(value)?.toString(),
          ),

          SizedBox(height: AppSpacing.lg),

          // Commercial Account
          Text('Commercial Account', style: AppTextStyle.regularHintText),
          SizedBox(height: AppSpacing.sm),

          AppTextField(
            controller: controller.commercialAccountController,
            hintText: 'Enter your commercial account',
            keyboardType: TextInputType.text,
            prefixIcon: const Icon(Icons.business_outlined),
            validator: (value) => Validator.nameValidator(value)?.toString(),
          ),

          SizedBox(height: AppSpacing.lg),

          // Store License
          Text('Store License', style: AppTextStyle.regularHintText),
          SizedBox(height: AppSpacing.sm),

          // GetBuilder<RegisterController>(
          //   builder: (controller) {
          //     return Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         OutlinedButton.icon(
          //           onPressed: () {
          //             // We will implement image picker next.
          //           },
          //           icon: const Icon(Icons.upload_file),
          //           label: const Text('Choose Store License'),
          //         ),

          //         if (controller.storeLicensePath != null)
          //           Text(
          //             'License image selected',
          //             style: AppTextStyle.regularHintText,
          //           ),
          //       ],
          //     );
          //   },
          // ),
          GetBuilder<RegisterController>(
            builder: (controller) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {
                      Get.bottomSheet(
                        SafeArea(
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.photo_library),
                                  title: const Text('Gallery'),
                                  onTap: () {
                                    Get.back();
                                    controller.pickStoreLicense(
                                      ImageSource.gallery,
                                    );
                                  },
                                ),
                                ListTile(
                                  leading: const Icon(Icons.camera_alt),
                                  title: const Text('Camera'),
                                  onTap: () {
                                    Get.back();
                                    controller.pickStoreLicense(
                                      ImageSource.camera,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Choose Store License'),
                  ),

                  if (controller.storeLicensePath != null) ...[
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        File(controller.storeLicensePath!),
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        controller.storeLicensePath = null;
                        controller.update();
                      },
                      child: const Text('Remove Image'),
                    ),
                  ],
                ],
              );
            },
          ),
          SizedBox(height: AppSpacing.lg),

          // Register Button
          CustomButton(
            onPressed: () {
              if (controller.formKey.currentState!.validate()) {
                controller.register(
                  name: controller.nameController.text.trim(),
                  email: controller.emailController.text.trim(),
                  password: controller.passwordController.text,
                );
              }
            },
            text: 'REGISTER',
          ),

          SizedBox(height: AppSpacing.md),

          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              children: [
                Text(
                  'By joining I agree to receive emails from Geeta.',
                  style: AppTextStyle.semismall12,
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
