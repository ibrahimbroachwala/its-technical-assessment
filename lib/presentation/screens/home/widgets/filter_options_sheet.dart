import 'package:flutter/material.dart';

import '../../../../domain/entities/delivery.dart';
import '../../../../utils/extensions.dart';

import '../../../styles/app_buttons.dart';
import '../../../styles/app_chip.dart';
import '../../../styles/app_colors.dart';
import '../../../styles/app_text.dart';

Future<void> showFilterOptionsSheet(BuildContext context, Function(DeliveryStatus?) onFilterOptionConfirm) async {
  await showModalBottomSheet(
    context: context,

    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(12))),
    useRootNavigator: true,
    showDragHandle: true,
    builder: (context) => FilterOptionsBottomSheet(onReasonConfirm: onFilterOptionConfirm),
  );
}

class FilterOptionsBottomSheet extends StatefulWidget {
  const FilterOptionsBottomSheet({required this.onReasonConfirm, super.key});

  final Function(DeliveryStatus?) onReasonConfirm;

  @override
  State<FilterOptionsBottomSheet> createState() => _FilterOptionsBottomSheetState();
}

class _FilterOptionsBottomSheetState extends State<FilterOptionsBottomSheet> {
  DeliveryStatus? _selectedFilter = DeliveryStatus.pending;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: .start,
        children: [
          Text('Select Delivery Status', style: AppTextStyles.h3),
          verticalSpace(12),
          RadioGroup<DeliveryStatus>(
            groupValue: _selectedFilter,
            onChanged: (value) {
              setState(() {
                _selectedFilter = value;
              });
            },
            child: Column(
              crossAxisAlignment: .start,
              children: <Widget>[
                RadioListTile(
                  dense: true,
                  title: Align(
                    alignment: Alignment.centerLeft,
                    child: AppChip(label: 'Pending', backgroundColor: DeliveryStatus.pending.color),
                  ),
                  value: DeliveryStatus.pending,
                ),
                RadioListTile(
                  dense: true,
                  title: Align(
                    alignment: Alignment.centerLeft,
                    child: AppChip(label: 'Delivered', backgroundColor: DeliveryStatus.delivered.color),
                  ),
                  value: DeliveryStatus.delivered,
                ),
                RadioListTile(
                  dense: true,
                  title: Align(
                    alignment: Alignment.centerLeft,
                    child: AppChip(label: 'Failed', backgroundColor: DeliveryStatus.failed.color),
                  ),
                  value: DeliveryStatus.failed,
                ),
              ],
            ),
          ),

          verticalSpace(16),
          SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                horizontalSpace(8),
                Flexible(
                  child: AppButton(
                    backgroundColor: AppColors.secondaryColor,
                    labelColor: AppColors.textColor,
                    onPressed: () {
                      widget.onReasonConfirm(null);
                    },
                    label: 'Clear',
                  ),
                ),
                horizontalSpace(8),
                Flexible(
                  child: AppButton(
                    onPressed: () {
                      widget.onReasonConfirm.call(_selectedFilter);
                    },
                    label: 'Apply',
                  ),
                ),
              ],
            ),
          ),
          verticalSpace(12),
        ],
      ),
    );
  }
}
