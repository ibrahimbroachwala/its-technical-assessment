import 'package:delivery_tracker/domain/entities/delivery.dart';

abstract interface class DeliveryRepository {
  Future<void> updateDelivery(Delivery delivery);

  Future<List<Delivery>> getDeliveries();

  //Helper for seeding Data
  Future<void> pushDeliveries(List<Delivery> deliveries);
}
