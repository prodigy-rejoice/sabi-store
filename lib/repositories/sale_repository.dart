import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/sale.dart';

class SaleRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _currentUserId => _auth.currentUser?.uid ?? 'default_business';

  CollectionReference<Map<String, dynamic>> get _salesRef =>
      _firestore.collection('businesses').doc(_currentUserId).collection('sales');

  CollectionReference<Map<String, dynamic>> get _productsRef =>
      _firestore.collection('businesses').doc(_currentUserId).collection('products');

  Stream<List<Sale>> salesStream() {
    return _salesRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return Sale.fromJson(data);
      }).toList();
    }).handleError((error) {
      print('[SaleRepository] Firestore stream error: $error');
      return <Sale>[];
    });
  }

  Future<List<Sale>> getSales() async {
    try {
      final snapshot = await _salesRef.get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return Sale.fromJson(data);
      }).toList();
    } catch (e) {
      print('[SaleRepository] getSales error: $e');
      return [];
    }
  }

  Future<void> saveSale(Sale sale) async {
    try {
      final docRef = sale.id.isNotEmpty ? _salesRef.doc(sale.id) : _salesRef.doc();
      final json = sale.toJson();
      json['id'] = docRef.id;
      await docRef.set(json, SetOptions(merge: true));
    } catch (e) {
      print('[SaleRepository] saveSale error: $e');
    }
  }

  Future<void> saveSaleAndDeductStock({
    required Sale sale,
    required String itemName,
    required int quantityToDeduct,
  }) async {
    try {
      await _firestore.runTransaction((transaction) async {
        final querySnapshot = await _productsRef.get();
        DocumentSnapshot<Map<String, dynamic>>? matchedDoc;

        for (final doc in querySnapshot.docs) {
          final name = (doc.data()['name'] as String? ?? '').toLowerCase();
          if (name == itemName.toLowerCase()) {
            matchedDoc = doc;
            break;
          }
        }

        if (matchedDoc != null && matchedDoc.exists) {
          final freshDoc = await transaction.get(matchedDoc.reference);
          final currentStock = (freshDoc.data()?['stockQuantity'] as num?)?.toInt() ?? 0;
          final newStock = currentStock - quantityToDeduct;

          transaction.update(matchedDoc.reference, {
            'stockQuantity': newStock < 0 ? 0 : newStock,
          });
        }

        final saleDocRef = sale.id.isNotEmpty ? _salesRef.doc(sale.id) : _salesRef.doc();
        final saleJson = sale.toJson();
        saleJson['id'] = saleDocRef.id;
        transaction.set(saleDocRef, saleJson);
      });
    } catch (e) {
      print('[SaleRepository] saveSaleAndDeductStock error: $e');
      await saveSale(sale);
    }
  }

  Future<void> markAsPaid(String saleId) async {
    try {
      final docRef = _salesRef.doc(saleId);
      await _firestore.runTransaction((txn) async {
        final doc = await txn.get(docRef);
        final total = (doc.data()?['totalAmount'] as num?)?.toDouble() ?? 0.0;
        txn.update(docRef, {
          'amountPaid': total,
          'amountOwed': 0.0,
          'status': 'paid',
          'isPaid': true,
        });
      });
    } catch (e) {
      print('[SaleRepository] markAsPaid error: $e');
    }
  }
}

