// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:ui';

import 'package:flutter/material.dart';

class Delivery {
  final String id;
  final String hofIts;
  final String name;
  final String address;
  final String contact;
  final DeliveryStatus deliveryStatus;
  final bool isSynced;
  final LatLong position;

  Delivery({
    required this.id,
    required this.hofIts,
    required this.name,
    required this.address,
    required this.contact,
    required this.deliveryStatus,
    required this.isSynced,
    required this.position,
  });

  static Delivery fromMap(Map<String, dynamic> json) {
    return Delivery(
      id: json['id'],
      hofIts: json['hofIts'],
      name: json['name'],
      address: json['address'],
      contact: json['contact'],
      isSynced: json['isSynced'] ?? false,
      deliveryStatus: DeliveryStatus.values.firstWhere(
        (e) => e.toString() == 'DeliveryStatus.${json['deliveryStatus']}',
      ),
      position: LatLong(latitude: json['position']['latitude'], longitude: json['position']['longitude']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'hofIts': hofIts,
      'name': name,
      'address': address,
      'contact': contact,
      'deliveryStatus': deliveryStatus.name,
      'position': position.toJson(),
      'isSynced': isSynced,
    };
  }

  Delivery copyWith({
    String? id,
    String? hofIts,
    String? name,
    String? address,
    String? contact,
    DeliveryStatus? deliveryStatus,
    bool? isSynced,
    LatLong? position,
  }) {
    return Delivery(
      id: id ?? this.id,
      hofIts: hofIts ?? this.hofIts,
      name: name ?? this.name,
      address: address ?? this.address,
      contact: contact ?? this.contact,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      isSynced: isSynced ?? this.isSynced,
      position: position ?? this.position,
    );
  }
}

class LatLong {
  final double latitude;
  final double longitude;

  LatLong({required this.latitude, required this.longitude});

  Map<String, dynamic> toJson() {
    return {'latitude': latitude, 'longitude': longitude};
  }

  LatLong fromJson(Map<String, dynamic> json) {
    return LatLong(latitude: json['latitude'], longitude: json['longitude']);
  }
}

enum DeliveryStatus {
  pending(Colors.orange),
  delivered(Colors.green),
  failed(Colors.red);

  const DeliveryStatus(this.color);
  final Color color;
}
