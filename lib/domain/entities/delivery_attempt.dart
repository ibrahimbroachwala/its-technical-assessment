// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'delivery.dart';

class DeliveryAttempt {
  final DeliveryStatus deliveryStatus;
  final DateTime createdAt;
  final String? attemptedBy;
  final String? failureReason;
  final LatLong? location;

  DeliveryAttempt({
    required this.deliveryStatus,
    required this.createdAt,
    this.attemptedBy,
    this.failureReason,
    this.location,
  });

  DeliveryAttempt copyWith({
    DeliveryStatus? deliveryStatus,
    DateTime? createdAt,
    String? attemptedBy,
    String? failureReason,
    LatLong? location,
  }) {
    return DeliveryAttempt(
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      createdAt: createdAt ?? this.createdAt,
      attemptedBy: attemptedBy ?? this.attemptedBy,
      failureReason: failureReason ?? this.failureReason,
      location: location ?? this.location,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryStatus': deliveryStatus.name,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'attemptedBy': attemptedBy,
      'failureReason': failureReason,
      'location': location?.toMap(),
    };
  }

  factory DeliveryAttempt.fromMap(Map<String, dynamic> map) {
    return DeliveryAttempt(
      deliveryStatus: DeliveryStatus.values.firstWhere(
        (e) => e.name == map['deliveryStatus'],
        orElse: () => DeliveryStatus.values.first,
      ),
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      attemptedBy: map['attemptedBy'] as String?,
      failureReason: map['failureReason'] as String?,
      location: map['location'] != null
          ? LatLong(latitude: map['location']['latitude'], longitude: map['location']['longitude'])
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory DeliveryAttempt.fromJson(String source) =>
      DeliveryAttempt.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'DeliveryAttempt(status: $deliveryStatus, createdAt: $createdAt, attemptedBy: $attemptedBy, failureReason: $failureReason, location: $location)';
  }

  @override
  bool operator ==(covariant DeliveryAttempt other) {
    if (identical(this, other)) return true;

    return other.deliveryStatus == deliveryStatus &&
        other.createdAt == createdAt &&
        other.attemptedBy == attemptedBy &&
        other.failureReason == failureReason &&
        other.location == location;
  }

  @override
  int get hashCode {
    return deliveryStatus.hashCode ^
        createdAt.hashCode ^
        attemptedBy.hashCode ^
        failureReason.hashCode ^
        location.hashCode;
  }
}
