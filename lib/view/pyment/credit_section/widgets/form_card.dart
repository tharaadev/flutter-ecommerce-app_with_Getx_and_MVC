import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http_task/core/route/app_route.dart';

import 'package:http_task/core/constant/app_style.dart';
import 'package:http_task/core/helper_function/validator.dart';
import 'package:http_task/core/responsive_ui/app_spacing.dart';
import 'package:http_task/core/services/notification_services.dart';
import 'package:http_task/view/pyment/controller_section/payment_controller.dart';

import 'package:http_task/widgets/custom_button.dart';
import 'package:http_task/widgets/custom_text_field.dart';

class FormCard extends StatefulWidget {
  FormCard({super.key});

  @override
  State<FormCard> createState() => _FormCardState();
}

class _FormCardState extends State<FormCard> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  TextEditingController numberController = TextEditingController();

  TextEditingController dateController = TextEditingController();

  TextEditingController cvcController = TextEditingController();

  TextEditingController nameController = TextEditingController();
  final controller = Get.find<PaymentController>();
  @override
  void dispose() {
    numberController.dispose();
    dateController.dispose();
    cvcController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppSpacing.xxl),
          Text("Name on card", style: AppTextStyle.regularHintText),
          SizedBox(height: AppSpacing.sm),
          AppTextField(
            controller: nameController,
            hintText: "Shama ",
            keyboardType: TextInputType.name,

            validator: (value) {
              return Validator.nameValidator(value);
            },
          ),

          SizedBox(height: AppSpacing.lg),
          Text("Card Number", style: AppTextStyle.regularHintText),
          SizedBox(height: AppSpacing.sm),
          AppTextField(
            controller: numberController,
            hintText: "712 768 777 555",
            keyboardType: TextInputType.number,

            validator: (value) {
              return Validator.nameValidator(value);
            },
          ),
          SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    Text("Expirty date", style: AppTextStyle.regularHintText),
                    SizedBox(height: AppSpacing.sm),
                    AppTextField(
                      controller: dateController,
                      hintText: "7/12",
                      keyboardType: TextInputType.datetime,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  children: [
                    Text("CVC", style: AppTextStyle.regularHintText),
                    SizedBox(height: AppSpacing.sm),
                    AppTextField(
                      controller: cvcController,
                      hintText: "474",
                      keyboardType: TextInputType.number,
                      suffixIcon: Icon(
                        Icons.credit_card_outlined,
                        color: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: AppSpacing.lg),
          Obx(
            () => CustomButton(
              onPressed: controller.isLoading.value
                  ? null
                  : controller.processPayment,
              text: controller.isLoading.value
                  ? 'Checking device security...'
                  : 'Use This Card',
            ),
          ),
          // CustomButton(
          //   onPressed: () async {
          //     await NotificationServices().showLocalNotification(
          //       id: 2,
          //       title: 'تم الدفع بنجاح',
          //       body: 'تم تأكيد طلبك بنجاح',
          //     );
          //     Get.toNamed(AppRoute.successOrder);
          //   },

          //   text: "Use This Card",
          // ),
          SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }
}
