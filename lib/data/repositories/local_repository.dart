import 'package:delivery_tracker/domain/entities/delivery.dart';



//Use sharedpref for now, later we can go for sqflite or hive for local storage
class LocalRepository {

  Future<void> updateDelivery(Delivery delivery) async {
    // Implement the logic to update a delivery in the local repository
  }

  Future<List<Delivery>> getDeliveries() async {
    // Implement the logic to retrieve deliveries from the local repository
    return [];
  }
}
