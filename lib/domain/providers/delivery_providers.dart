import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/datasource/firestore_api.dart';
import '../../data/repositories/local_repository.dart';
import '../../data/repositories/remote_repository.dart';
import '../entities/delivery.dart';
import '../repositories/delivery_repository.dart';
import 'shared_pref_provider.dart';

part 'delivery_providers.g.dart';

@riverpod
FirestoreAPI firestoreApi(Ref ref) {
  return FirestoreAPI(FirebaseFirestore.instance);
}

@riverpod
DeliveryRepository localDeliveryRepository(Ref ref) {
  return LocalDeliveryRepository(ref.watch(sharedPreferencesProvider));
}

@riverpod
DeliveryRepository remoteDeliveryRepository(Ref ref) {
  return RemoteDeliveryRepository(ref.watch(firestoreApiProvider));
}
