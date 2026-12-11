import 'dart:core';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/collections.dart';
import '../../domain/entities/delivery.dart';
import '../../services/logging_service/logger.dart';

class FirestoreAPI {
  FirestoreAPI(this._firestore);

  final FirebaseFirestore _firestore;

  Future<void> updateDelivery(String deliveryId, Map<String, dynamic> data) async {
    //Conflict resolution via transaction
    await _firestore.runTransaction((transaction) async {
      final docRef = _firestore.collection(FirestoreCollections.delivery).doc(deliveryId);

      final doc = await transaction.get(docRef);

      final oldDeliveryDoc = Delivery.fromMap(doc.data() as Map<String, dynamic>);
      final newDeliveryDoc = Delivery.fromMap(data);

      logDebug(
        'oldDeliveryDoc.lastDeliveryAttempt?.createdAt ${oldDeliveryDoc.lastDeliveryAttempt?.createdAt} ---- newDeliveryDoc.lastDeliveryAttempt?.createdAt ${newDeliveryDoc.lastDeliveryAttempt?.createdAt}',
      );
      final result = oldDeliveryDoc.lastDeliveryAttempt?.createdAt.compareTo(
        newDeliveryDoc.lastDeliveryAttempt?.createdAt ?? DateTime.now(),
      );

      logDebug('date comparison result $result');

      if (result != null && result > 0) {
        //return without saving since the old doc was saved after the new doc
        return;
      }
      logDebug('Updating ${deliveryId} with status ${newDeliveryDoc.deliveryStatus}');
      transaction.set(docRef, data, SetOptions(merge: true));
    });
  }

  Future<List<Map<String, dynamic>>> getDeliveries() async {
    final querySnapshot = await _firestore
        .collection(FirestoreCollections.delivery)
        .get(const GetOptions(source: Source.server)); //Force firebase to fetch from server
    return querySnapshot.docs.map((doc) => doc.data()).toList();
  }

  Future<void> pushDeliveries(List<Delivery> deliveries) async {
    try {
      await Future.wait(
        deliveries.map(
          (delivery) => _firestore.collection(FirestoreCollections.delivery).doc(delivery.hofIts).set(delivery.toMap()),
        ),
      );
    } catch (e) {
      logDebug('Error pushing deliveries: $e');
    }
  }

  String? get userId => FirebaseAuth.instance.currentUser?.uid;
  String? get email => FirebaseAuth.instance.currentUser?.email;

  Future<void> updateFCMId(String id) async {
    if (FirebaseAuth.instance.currentUser != null) {
      await _firestore.collection(FirestoreCollections.user).doc(userId).set({'email': email, 'fid': id});
    }
  }
}
