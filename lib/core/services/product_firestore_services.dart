import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http_task/modle/products_modle.dart';

class ProductFirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _products =>
      _firestore.collection('products');

  // READ: قراءة جميع المنتجات
  Future<List<ProductsModel>> getProducts() async {
    final snapshot = await _products.get();

    return snapshot.docs.map((doc) {
      final product = ProductsModel.fromJson(doc.data());

      // حفظ معرّف مستند Firestore بشكل منفصل
      product.firestoreId = doc.id;

      return product;
    }).toList();
  }

  // READ: قراءة منتج واحد باستخدام معرّف مستند Firestore
  Future<ProductsModel?> getProductById(String firestoreId) async {
    final doc = await _products.doc(firestoreId).get();

    if (!doc.exists || doc.data() == null) {
      return null;
    }

    final product = ProductsModel.fromJson(doc.data()!);
    product.firestoreId = doc.id;

    return product;
  }

  // CREATE: إضافة منتج جديد

  Future<String> addProductData(Map<String, dynamic> data) async {
    final doc = await _products.add(data);
    return doc.id;
  }

  // UPDATE: تعديل منتج موجود
  Future<void> updateProduct({
    required String firestoreId,
    required Map<String, dynamic> data,
  }) async {
    await _products.doc(firestoreId).update(data);
  }

  // DELETE: حذف منتج
  Future<void> deleteProduct(String firestoreId) async {
    await _products.doc(firestoreId).delete();
  }
}
