import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_ce/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/datasource/firestore_api.dart';
import '../../data/repositories/local_repository.dart';
import '../../data/repositories/remote_repository.dart';
import '../repositories/delivery_repository.dart';

part 'delivery_providers.g.dart';

@riverpod
FirestoreAPI firestoreApi(Ref ref) {
  return FirestoreAPI(FirebaseFirestore.instance);
}

@Riverpod(keepAlive: true)
DeliveryRepository localDeliveryRepository(Ref ref) {
  final box = Hive.box<String>(LocalDeliveryRepository.boxName);
  return LocalDeliveryRepository(box);
}

@Riverpod(keepAlive: true)
DeliveryRepository remoteDeliveryRepository(Ref ref) {
  return RemoteDeliveryRepository(ref.watch(firestoreApiProvider));
}
