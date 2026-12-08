import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';

import '../../../core/widgets/ui.dart';

/// Label + big value (finance summaries).
class MoneyStat extends StatelessWidget {
  const MoneyStat(this.label, this.value, {super.key, this.color});
  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
        Text(value, style: AppTextStyles.title.copyWith(color: color)),
      ],
    );
  }
}

/// Profit with a word for losses (never color alone).
String profitText(int profit) =>
    profit < 0 ? '${FinanceStrings.loss} ${Fmt.money(-profit)}' : Fmt.money(profit);

Color profitColor(int profit) => profit < 0 ? AppColors.danger : AppColors.success;

/// Profit badge: icon + word + color.
class ProfitBadge extends StatelessWidget {
  const ProfitBadge({super.key, required this.profit});
  final int profit;

  @override
  Widget build(BuildContext context) {
    return StatusBadge(
      icon: profit < 0 ? CupertinoIcons.arrow_down_right : CupertinoIcons.arrow_up_right,
      label: profitText(profit),
      color: profitColor(profit),
    );
  }
}
