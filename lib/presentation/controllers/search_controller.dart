import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/delivery.dart';

part 'search_controller.g.dart';

@riverpod
class SearchController extends _$SearchController {
  @override
  String build() {
    return '';
  }

  void updateText(String text) => state = text;
  void clearText() => state = '';
}

@riverpod
class FilterController extends _$FilterController {
  @override
  DeliveryStatus? build() {
    return DeliveryStatus.pending;
  }

  void updateFilter(DeliveryStatus? filter) => state = filter;
  void clearFilter() => state = null;
}
