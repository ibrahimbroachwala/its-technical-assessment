class Delivery {
  final String id;
  final String itsId;
  final String name;
  final String address;
  final String contact;
  final DeliveryStatus deliveryStatus;
  final Position position;

  Delivery({
    required this.id,
    required this.itsId,
    required this.name,
    required this.address,
    required this.contact,
    required this.deliveryStatus,
    required this.position,
  });

  static Delivery fromMap(Map<String, dynamic> json) {
    return Delivery(
      id: json['id'],
      itsId: json['itsId'],
      name: json['name'],
      address: json['address'],
      contact: json['contact'],
      deliveryStatus: DeliveryStatus.values.firstWhere(
        (e) => e.toString() == 'DeliveryStatus.${json['deliveryStatus']}',
      ),
      position: Position(latitude: json['position']['latitude'], longitude: json['position']['longitude']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'itsId': itsId,
      'name': name,
      'address': address,
      'contact': contact,
      'deliveryStatus': deliveryStatus.name,
      'position': position.toJson(),
    };
  }
}

class Position {
  final double latitude;
  final double longitude;

  Position({required this.latitude, required this.longitude});

  Map<String, dynamic> toJson() {
    return {'latitude': latitude, 'longitude': longitude};
  }

  Position fromJson(Map<String, dynamic> json) {
    return Position(latitude: json['latitude'], longitude: json['longitude']);
  }
}

enum DeliveryStatus { pending, delivered, failed }
