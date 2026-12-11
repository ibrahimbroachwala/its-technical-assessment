import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/extensions.dart';
import '../../../styles/app_buttons.dart';
import '../../../styles/app_colors.dart';
import '../../../controllers/search_controller.dart';
import 'filter_options_sheet.dart';

class SearchAndFilterBar extends ConsumerStatefulWidget {
  const SearchAndFilterBar({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SearchAndFilterBarState();
}

class _SearchAndFilterBarState extends ConsumerState<SearchAndFilterBar> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search name, address or ITS ',
                prefixIcon: const Icon(Icons.search),
                fillColor: AppColors.white,
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    ref.read(searchControllerProvider.notifier).clearText();
                  },
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (text) => ref.read(searchControllerProvider.notifier).updateText(text),
            ),
          ),
          horizontalSpace(8),
          SizedBox(
            width: 64,
            height: 50,
            child: AppButton(
              backgroundColor: AppColors.accentColor,
              onPressed: () {
                showFilterOptionsSheet(context, (selectedFilter) {
                  ref.read(filterControllerProvider.notifier).updateFilter(selectedFilter);
                  context.pop();
                });
              },
              icon: const Icon(Icons.filter_list_rounded, color: AppColors.white, size: 22),
              label: '',
            ),
          ),
        ],
      ),
    );
  }
}
