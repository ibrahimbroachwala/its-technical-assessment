import 'dart:convert';

import 'package:delivery_tracker/domain/entities/delivery.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import '../../domain/repositories/delivery_repository.dart';
import '../../services/logging_service/logger.dart';

//Use sharedpref for now, later we can go for sqflite or hive for local storage
class LocalDeliveryRepository implements DeliveryRepository {
  LocalDeliveryRepository(this.box);

  static String boxName = 'deliveries';

  final Box box;

  @override
  Future<void> updateDelivery(Delivery delivery) async {
    //We can replace the entire oject by using the key
    await box.put(delivery.hofIts, jsonEncode(delivery.toMap()));
  }

  @override
  Future<List<Delivery>> getDeliveries() async {
    return box.values.map((e) {
      final deliveryMap = jsonDecode(e);
      return Delivery.fromMap(deliveryMap);
    }).toList();
  }

  @override
  Future<void> pushDeliveries(List<Delivery> deliveries) async {
    try {
      await box.clear();

      for (final delivery in deliveries) {
        final json = jsonEncode(delivery.toMap());
        await box.put(delivery.hofIts, json);
      }
    } catch (e) {
      logDebug(e.toString());
    }
  }
}
