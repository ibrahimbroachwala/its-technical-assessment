import 'package:delivery_tracker/data/datasource/firestore_api.dart';
import 'package:delivery_tracker/domain/entities/delivery.dart';
import 'package:delivery_tracker/domain/repositories/delivery_repository.dart';

import '../../services/logging_service/logger.dart';

class RemoteDeliveryRepository implements DeliveryRepository {
  RemoteDeliveryRepository(this._firestoreapi);

  final FirestoreAPI _firestoreapi;

  @override
  Future<void> updateDelivery(Delivery delivery) async {
    try {
      final syncedDelivery = delivery.copyWith(isSynced: true);
      await _firestoreapi.updateDelivery(delivery.hofIts, syncedDelivery.toMap());
    } catch (e) {
      logDebug(e.toString());
    }
  }

  @override
  Future<List<Delivery>> getDeliveries() async {
    final deliveryMaps = await _firestoreapi.getDeliveries();
    return deliveryMaps.map(Delivery.fromMap).toList();
  }

  @override
  Future<void> pushDeliveries(List<Delivery> deliveries) async {
    await _firestoreapi.pushDeliveries(deliveries);
  }
}
