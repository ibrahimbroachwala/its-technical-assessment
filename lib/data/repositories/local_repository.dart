import 'dart:convert';

import 'package:delivery_tracker/domain/entities/delivery.dart';
import 'package:flutter/rendering.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/repositories/delivery_repository.dart';
import '../datasource/dummy_deliveries.dart';

//Use sharedpref for now, later we can go for sqflite or hive for local storage
class LocalDeliveryRepository implements DeliveryRepository {
  LocalDeliveryRepository(this.prefs);

  final SharedPreferences prefs;

  @override
  Future<void> updateDelivery(Delivery delivery) async {
    debugPrint('UpdateDelivery Called');

    final localDeliveries = await getDeliveries();

    //Fetch index of item to update
    int indexToChange = localDeliveries.indexWhere((element) {
      return element.hofIts == delivery.hofIts;
    });

    //Update item
    localDeliveries[indexToChange] = delivery;

    //Update the lsit
    final updatedList = localDeliveries.map((delivery) => jsonEncode(delivery.toMap())).toList();

    print(updatedList);

    //Save back the lsit
    await prefs.setStringList('delivery_list', updatedList);
  }

  @override
  Future<List<Delivery>> getDeliveries() async {
    final jsonStringList = prefs.getStringList('delivery_list');

    if (jsonStringList != null) {
      return jsonStringList.map((jsonString) => Delivery.fromMap(jsonDecode(jsonString))).toList();
    }
    return [];
  }

  @override
  Future<void> pushDeliveries() async {
    //Update the lsit
    final updatedList = DELIVERIES.map((delivery) => jsonEncode(delivery.toMap())).toList();

    //Save back the lsit
    await prefs.setStringList('delivery_list', updatedList);
  }
}
