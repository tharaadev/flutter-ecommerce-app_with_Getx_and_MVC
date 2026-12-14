import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http_task/core/services/product_firestore_services.dart';
import 'package:http_task/view/create_product/new_product_controlloer/new_producr_controller.dart';
import 'package:http_task/view/create_product/view_new_products/widget_new_product/form_product.dart';

class AddProductPage extends StatefulWidget {
  final String apiUrl;
  final String? token;

  const AddProductPage({super.key, required this.apiUrl, this.token});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _categoryIdController = TextEditingController();
  final _imageController = TextEditingController();

  late final AddProductService _service;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _service = AddProductService(
      productService: Get.find<ProductFirestoreService>(),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _categoryIdController.dispose();
    _imageController.dispose();

    super.dispose();
  }

  Future<void> _submitProduct() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _isLoading = true;
    });

    try {
      await _service.addProduct(
        title: _titleController.text.trim(),
        price: double.parse(_priceController.text.trim()),
        description: _descriptionController.text.trim(),
        categoryId: int.parse(_categoryIdController.text.trim()),
        image: _imageController.text.trim(),
      );

      if (!mounted) return;

      _showMessage('تمت إضافة المنتج بنجاح');

      Navigator.pop(context, true);
    } catch (e, stackTrace) {
      debugPrint('Add product error: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      _showMessage('حدث خطأ أثناء إضافة المنتج', isError: true);
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? Colors.red : Colors.green,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text("إضافة منتج"), centerTitle: true),
        body: SafeArea(
          child: ProductForm(
            formKey: _formKey,
            titleController: _titleController,
            priceController: _priceController,
            descriptionController: _descriptionController,
            categoryIdController: _categoryIdController,
            imageController: _imageController,
            isLoading: _isLoading,
            onSubmit: _submitProduct,
          ),
        ),
      ),
    );
  }
}
