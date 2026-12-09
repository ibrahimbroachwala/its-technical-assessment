import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreAPI {
  FirestoreAPI(this._firestore);

  final FirebaseFirestore _firestore;

  final isUserLoggedIn = FirebaseAuth.instance.currentUser != null; // Placeholder for user authentication status

  Future<void> updateDelivery(String deliveryId, Map<String, dynamic> data) async {
    await _firestore.collection('deliveries').doc(deliveryId).update(data);
  }

  Future<List<Map<String, dynamic>>> getDeliveries() async {
    final querySnapshot = await _firestore.collection('deliveries').get();
    return querySnapshot.docs.map((doc) => doc.data()).toList();
  }
}
