import 'package:flutter/material.dart';
import 'package:http_task/view/create_product/view_new_products/widget_new_product/add_button.dart';

class ProductForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  final TextEditingController titleController;
  final TextEditingController priceController;
  final TextEditingController descriptionController;
  final TextEditingController categoryIdController;
  final TextEditingController imageController;

  final bool isLoading;
  final VoidCallback onSubmit;

  const ProductForm({
    super.key,
    required this.formKey,
    required this.titleController,
    required this.priceController,
    required this.descriptionController,
    required this.categoryIdController,
    required this.imageController,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "بيانات المنتج",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Text(
            "أدخل معلومات المنتج ثم اضغط على إضافة المنتج",
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),

          const SizedBox(height: 24),

          TextFormField(
            controller: titleController,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: "اسم المنتج",
              hintText: "مثال: New Product",
              prefixIcon: Icon(Icons.shopping_bag_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              return _requiredValidator(value, "اسم المنتج");
            },
          ),

          const SizedBox(height: 16),

          TextFormField(
            controller: priceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: "السعر",
              hintText: "مثال: 10",
              prefixIcon: Icon(Icons.attach_money),
              border: OutlineInputBorder(),
            ),
            validator: _priceValidator,
          ),

          const SizedBox(height: 16),

          TextFormField(
            controller: descriptionController,
            maxLines: 4,
            textInputAction: TextInputAction.newline,
            decoration: const InputDecoration(
              labelText: "الوصف",
              hintText: "اكتب وصف المنتج",
              prefixIcon: Icon(Icons.description_outlined),
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            validator: (value) {
              return _requiredValidator(value, "وصف المنتج");
            },
          ),

          const SizedBox(height: 16),

          TextFormField(
            controller: categoryIdController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: "رقم التصنيف",
              hintText: "مثال: 1",
              prefixIcon: Icon(Icons.category_outlined),
              border: OutlineInputBorder(),
            ),
            validator: _categoryValidator,
          ),

          const SizedBox(height: 16),

          TextFormField(
            controller: imageController,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.done,
            decoration: const InputDecoration(
              labelText: "رابط صورة المنتج",
              hintText: "https://placehold.co/600x400",
              prefixIcon: Icon(Icons.image_outlined),
              border: OutlineInputBorder(),
            ),
            validator: _imageValidator,
            onFieldSubmitted: (_) {
              onSubmit();
            },
          ),

          const SizedBox(height: 28),

          AddProductButton(isLoading: isLoading, onPressed: onSubmit),
        ],
      ),
    );
  }

  String? _requiredValidator(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return "يرجى إدخال $fieldName";
    }

    return null;
  }

  String? _priceValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "يرجى إدخال السعر";
    }

    final price = double.tryParse(value.trim());

    if (price == null) {
      return "السعر يجب أن يكون رقماً";
    }

    if (price <= 0) {
      return "السعر يجب أن يكون أكبر من صفر";
    }

    return null;
  }

  String? _categoryValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "يرجى إدخال رقم التصنيف";
    }

    if (int.tryParse(value.trim()) == null) {
      return "رقم التصنيف يجب أن يكون رقماً صحيحاً";
    }

    return null;
  }

  String? _imageValidator(String? value) {
    final error = _requiredValidator(value, "رابط الصورة");

    if (error != null) {
      return error;
    }

    final uri = Uri.tryParse(value!.trim());

    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      return "يرجى إدخال رابط صحيح";
    }

    return null;
  }
}
