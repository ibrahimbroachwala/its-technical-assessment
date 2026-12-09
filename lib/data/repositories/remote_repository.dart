import 'package:delivery_tracker/data/datasource/firestore_api.dart';
import 'package:delivery_tracker/domain/entities/delivery.dart';
import 'package:delivery_tracker/domain/repositories/delivery_repository.dart';

class RemoteRepository implements DeliveryRepository {
  RemoteRepository(this._firestoreapi);

  final FirestoreAPI _firestoreapi;

  @override
  Future<void> updateDelivery(Delivery delivery) async {
    await _firestoreapi.updateDelivery(delivery.id, delivery.toMap());
  }

  @override
  Future<List<Delivery>> getDeliveries() async {
    final deliveryMaps = await _firestoreapi.getDeliveries();
    return deliveryMaps.map((map) => Delivery.fromMap(map)).toList();
  }
}
