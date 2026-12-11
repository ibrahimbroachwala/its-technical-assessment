import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/extensions.dart';

import '../../../styles/app_buttons.dart';
import '../../../styles/app_colors.dart';
import '../../../styles/app_text.dart';

Future<void> showFailureReasonSelectBottomSheet(BuildContext context, Function(String) onReasonConfirm) async {
  await showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(12))),
    useRootNavigator: true,
    showDragHandle: true,
    builder: (context) => DeliveryFailureReasonsSheet(onReasonConfirm: onReasonConfirm),
  );
}

class DeliveryFailureReasonsSheet extends StatefulWidget {
  const DeliveryFailureReasonsSheet({required this.onReasonConfirm, super.key});

  final Function(String) onReasonConfirm;

  @override
  State<DeliveryFailureReasonsSheet> createState() => _DeliveryFailureReasonsSheetState();
}

class _DeliveryFailureReasonsSheetState extends State<DeliveryFailureReasonsSheet> {
  String? _selectedReaason = 'Not at Home';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: .start,
        children: [
          Text('Select Failure Reason', style: AppTextStyles.h3),
          verticalSpace(12),
          RadioGroup<String>(
            groupValue: _selectedReaason,
            onChanged: (value) {
              setState(() {
                _selectedReaason = value;
              });
            },
            child: const Column(
              crossAxisAlignment: .start,
              children: <Widget>[
                RadioListTile(title: Text('Not at Home'), value: 'Not at Home'),
                RadioListTile(title: Text('Wrong Address'), value: 'Wrong Address'),
                RadioListTile(title: Text('Refused'), value: 'Refused'),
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
                      context
                        ..pop()
                        ..pop();
                    },
                    icon: const Icon(Icons.refresh_outlined, color: AppColors.primaryColor),
                    label: 'Re-Attempt',
                  ),
                ),
                horizontalSpace(8),
                Flexible(
                  child: AppButton(
                    onPressed: () {
                      widget.onReasonConfirm.call(_selectedReaason!);
                    },
                    icon: const Icon(Icons.clear_rounded),
                    label: 'Mark Failed',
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
