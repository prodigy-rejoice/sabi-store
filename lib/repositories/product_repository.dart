import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/product.dart';

class ProductRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _currentUserId => _auth.currentUser?.uid ?? 'default_business';

  CollectionReference<Map<String, dynamic>> get _productsRef =>
      _firestore.collection('businesses').doc(_currentUserId).collection('products');

  Stream<List<Product>> productsStream() {
    return _productsRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return Product.fromJson(data);
      }).toList();
    }).handleError((error) {
      print('[ProductRepository] Firestore stream error: $error');
      return <Product>[];
    });
  }

  Future<List<Product>> getProducts() async {
    try {
      final snapshot = await _productsRef.get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return Product.fromJson(data);
      }).toList();
    } catch (e) {
      print('[ProductRepository] getProducts error: $e');
      return [];
    }
  }

  Future<void> addProduct(Product product) async {
    try {
      final docRef = product.id.isNotEmpty
          ? _productsRef.doc(product.id)
          : _productsRef.doc();
      final json = product.toJson();
      json['id'] = docRef.id;
      await docRef.set(json, SetOptions(merge: true));
    } catch (e) {
      print('[ProductRepository] addProduct error: $e');
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      final docRef = _productsRef.doc(product.id);
      await docRef.set(product.toJson(), SetOptions(merge: true));
    } catch (e) {
      print('[ProductRepository] updateProduct error: $e');
    }
  }

  Future<void> updateStock(String productId, int newQuantity) async {
    try {
      await _productsRef.doc(productId).update({
        'stockQuantity': newQuantity,
      });
    } catch (e) {
      print('[ProductRepository] updateStock error: $e');
    }
  }

  Future<void> deleteProduct(String productId) async {
    try {
      await _productsRef.doc(productId).delete();
    } catch (e) {
      print('[ProductRepository] deleteProduct error: $e');
    }
  }
}
