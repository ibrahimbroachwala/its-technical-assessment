import 'package:delivery_tracker/data/datasource/firestore_api.dart';
import 'package:delivery_tracker/domain/entities/delivery.dart';
import 'package:delivery_tracker/domain/repositories/delivery_repository.dart';
import 'package:flutter/foundation.dart';

class RemoteDeliveryRepository implements DeliveryRepository {
  RemoteDeliveryRepository(this._firestoreapi);

  final FirestoreAPI _firestoreapi;

  @override
  Future<void> updateDelivery(Delivery delivery) async {
    debugPrint('Updating remote delivery ${delivery.deliveryStatus} ${delivery.id} ${delivery.hofIts}');
    final syncedDelivery = delivery.copyWith(isSynced: true);
    await _firestoreapi.updateDelivery(delivery.id, syncedDelivery.toMap());
  }

  @override
  Future<List<Delivery>> getDeliveries() async {
    final deliveryMaps = await _firestoreapi.getDeliveries();
    return deliveryMaps.map((map) => Delivery.fromMap(map)).toList();
  }

  @override
  Future<void> pushDeliveries() async {
    await _firestoreapi.pushDeliveries();
  }
}
