import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';

/// Два поля выбора даты («С» / «По»): на узкой ширине или крупном шрифте
/// располагаются вертикально, чтобы дата не обрезалась многоточием.
class AppDateRangeFields extends StatelessWidget {
  const AppDateRangeFields({
    super.key,
    required this.fromLabel,
    required this.fromText,
    required this.onFromChanged,
    required this.toLabel,
    required this.toText,
    required this.onToChanged,
    required this.firstDate,
    required this.lastDate,
  });

  final String fromLabel, fromText, toLabel, toText;
  final ValueChanged<DateTime> onFromChanged, onToChanged;
  final DateTime firstDate, lastDate;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scaled = MediaQuery.textScalerOf(context).scale(1) > 1.15;
        final stack = constraints.maxWidth < 340 || scaled;
        final from = AppDatePickerField(
          label: fromLabel,
          valueText: fromText,
          firstDate: firstDate,
          lastDate: lastDate,
          onChanged: onFromChanged,
        );
        final to = AppDatePickerField(
          label: toLabel,
          valueText: toText,
          firstDate: firstDate,
          lastDate: lastDate,
          onChanged: onToChanged,
        );
        if (stack) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              from,
              const SizedBox(height: AppSpacing.sm),
              to,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: from),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: to),
          ],
        );
      },
    );
  }
}
