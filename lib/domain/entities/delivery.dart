// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/material.dart';

import 'delivery_attempt.dart';

class Delivery {
  final String id;
  final String hofIts;
  final String name;
  final String address;
  final String contact;
  final DeliveryStatus deliveryStatus;
  final bool isSynced;
  final LatLong position;
  final DeliveryAttempt? lastDeliveryAttempt;

  Delivery({
    required this.id,
    required this.hofIts,
    required this.name,
    required this.address,
    required this.contact,
    required this.deliveryStatus,
    required this.isSynced,
    required this.position,
    this.lastDeliveryAttempt,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'hofIts': hofIts,
      'name': name,
      'address': address,
      'contact': contact,
      'deliveryStatus': deliveryStatus.name,
      'position': position.toMap(),
      'isSynced': isSynced,
      'lastDeliveryAttempt': lastDeliveryAttempt?.toMap(),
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
    DeliveryAttempt? lastDeliveryAttempt,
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
      lastDeliveryAttempt: lastDeliveryAttempt ?? this.lastDeliveryAttempt,
    );
  }

  factory Delivery.fromMap(Map<String, dynamic> map) {
    return Delivery(
      id: map['id'] as String,
      hofIts: map['hofIts'] as String,
      name: map['name'] as String,
      address: map['address'] as String,
      contact: map['contact'] as String,
      deliveryStatus: DeliveryStatus.values.firstWhere(
        (e) => e.name == map['deliveryStatus'],
        orElse: () => DeliveryStatus.values.first,
      ),
      position: LatLong(latitude: map['position']['latitude'], longitude: map['position']['longitude']),
      isSynced: map['isSynced'] as bool,

      lastDeliveryAttempt: map['lastDeliveryAttempt'] != null
          ? DeliveryAttempt.fromMap(map['lastDeliveryAttempt'] as Map<String, dynamic>)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Delivery.fromJson(String source) => Delivery.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Delivery(id: $id, hofIts: $hofIts, name: $name, address: $address, contact: $contact, deliveryStatus: $deliveryStatus, isSynced: $isSynced, position: $position, lastDeliveryAttempt: $lastDeliveryAttempt)';
  }

  @override
  bool operator ==(covariant Delivery other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.hofIts == hofIts &&
        other.name == name &&
        other.address == address &&
        other.contact == contact &&
        other.deliveryStatus == deliveryStatus &&
        other.isSynced == isSynced &&
        other.position == position &&
        other.lastDeliveryAttempt == lastDeliveryAttempt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        hofIts.hashCode ^
        name.hashCode ^
        address.hashCode ^
        contact.hashCode ^
        deliveryStatus.hashCode ^
        isSynced.hashCode ^
        position.hashCode ^
        lastDeliveryAttempt.hashCode;
  }
}

class LatLong {
  final double latitude;
  final double longitude;

  LatLong({required this.latitude, required this.longitude});

  Map<String, dynamic> toMap() {
    return {'latitude': latitude, 'longitude': longitude};
  }

  LatLong fromJson(Map<String, dynamic> json) {
    return LatLong(latitude: json['latitude'], longitude: json['longitude']);
  }
}

enum DeliveryStatus {
  pending(Colors.orangeAccent),
  delivered(Colors.greenAccent),
  failed(Colors.redAccent);

  const DeliveryStatus(this.color);
  final Color color;
}
