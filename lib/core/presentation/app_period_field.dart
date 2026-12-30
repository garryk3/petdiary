import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/domain/date_range.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/date_range_fields.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;

/// Пресет периода в [AppPeriodField].
enum AppPeriodPreset { month, year, all, custom }

/// Результат выбора периода: диапазон и выбранный пресет.
final class AppPeriodSelection {
  const AppPeriodSelection({required this.range, required this.preset});

  final DateRange range;
  final AppPeriodPreset preset;
}

/// Поле выбора периода: показывает точный интервал «дата–дата», по тапу
/// открывает диалог с пресетами «Месяц» / «Год» / «Всё время» и
/// произвольным диапазоном дат.
class AppPeriodField extends StatelessWidget {
  const AppPeriodField({
    super.key,
    required this.value,
    required this.today,
    this.earliest,
    required this.onChanged,
    this.onSelected,
    this.label,
    this.enabled = true,
  });

  final DateRange value;
  final LocalDate today;
  final LocalDate? earliest;
  final ValueChanged<DateRange> onChanged;
  final ValueChanged<AppPeriodSelection>? onSelected;
  final String? label;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    const formatter = DateFormatter();
    final text =
        '${formatter.format(value.start)}–${formatter.format(value.end)}';
    final field = AppFilterField(
      placeholder: text,
      semanticLabel: label == null ? text : '$label: $text',
      icon: shadcn.LucideIcons.calendarRange,
      onTap: enabled ? () => _open(context) : null,
    );
    return label == null
        ? field
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppText(label!, style: theme.textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.labelGap),
              field,
            ],
          );
  }

  Future<void> _open(BuildContext context) async {
    final box = context.findRenderObject();
    final anchorLeft = box is RenderBox && box.hasSize
        ? box.localToGlobal(Offset.zero).dx
        : null;
    final result = await showAppPeriodDialog(
      context,
      value: value,
      today: today,
      earliest: earliest,
      anchorLeft: anchorLeft,
    );
    if (result == null) return;
    final selected = onSelected;
    if (selected != null) {
      selected(result);
    } else {
      onChanged(result.range);
    }
  }
}

/// Диалог выбора периода: пресеты + произвольный диапазон дат.
Future<AppPeriodSelection?> showAppPeriodDialog(
  BuildContext context, {
  required DateRange value,
  required LocalDate today,
  LocalDate? earliest,
  double? anchorLeft,
}) {
  return showAppDialog<AppPeriodSelection>(
    context: context,
    anchorLeft: anchorLeft,
    maxWidth: 420,
    builder: (context) =>
        _PeriodDialog(value: value, today: today, earliest: earliest),
  );
}

class _PeriodDialog extends StatefulWidget {
  const _PeriodDialog({
    required this.value,
    required this.today,
    this.earliest,
  });

  final DateRange value;
  final LocalDate today;
  final LocalDate? earliest;

  @override
  State<_PeriodDialog> createState() => _PeriodDialogState();
}

class _PeriodDialogState extends State<_PeriodDialog> {
  late DateRange _draft = widget.value;

  DateRange get _monthPreset => DateRange(
    start: LocalDate(widget.today.year, widget.today.month, 1),
    end: widget.today,
  );

  DateRange get _yearPreset =>
      DateRange(start: LocalDate(widget.today.year, 1, 1), end: widget.today);

  DateRange get _allPreset {
    final start = widget.earliest ?? widget.today;
    return DateRange(
      start: start.compareTo(widget.today) > 0 ? widget.today : start,
      end: widget.today,
    );
  }

  void _applyPreset(DateRange range, AppPeriodPreset preset) =>
      Navigator.of(context)
          .pop(AppPeriodSelection(range: range, preset: preset));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const formatter = DateFormatter();
    return AppDialog(
      title: AppText(
        l10n.periodDialogTitle,
        style: AppTheme.of(context).textTheme.titleLarge,
      ),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final buttons = <Widget>[
                AppButton(
                  label: l10n.periodMonth,
                  variant: AppButtonVariant.tonal,
                  onPressed: () =>
                      _applyPreset(_monthPreset, AppPeriodPreset.month),
                ),
                AppButton(
                  label: l10n.periodYear,
                  variant: AppButtonVariant.tonal,
                  onPressed: () =>
                      _applyPreset(_yearPreset, AppPeriodPreset.year),
                ),
                AppButton(
                  label: l10n.periodAll,
                  variant: AppButtonVariant.tonal,
                  onPressed: () =>
                      _applyPreset(_allPreset, AppPeriodPreset.all),
                ),
              ];
              final scaled = MediaQuery.textScalerOf(context).scale(1) > 1.15;
              if (constraints.maxWidth < 300 || scaled) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    buttons[0],
                    const SizedBox(height: AppSpacing.xs),
                    buttons[1],
                    const SizedBox(height: AppSpacing.xs),
                    buttons[2],
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: buttons[0]),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: buttons[1]),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: buttons[2]),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.md),
          AppDateRangeFields(
            fromLabel: l10n.periodDateFrom,
            fromText: formatter.format(_draft.start),
            onFromChanged: (value) {
              final picked = LocalDate.fromDateTime(value);
              setState(() {
                _draft = DateRange.between(picked, _draft.end);
              });
            },
            toLabel: l10n.periodDateTo,
            toText: formatter.format(_draft.end),
            onToChanged: (value) {
              final picked = LocalDate.fromDateTime(value);
              setState(() {
                _draft = DateRange.between(_draft.start, picked);
              });
            },
            firstDate: DateTime(2000),
            lastDate: DateTime(
              widget.today.year,
              widget.today.month,
              widget.today.day + 365,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText(
            '${formatter.format(_draft.start)}–${formatter.format(_draft.end)}',
            style: AppTheme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: [
        AppButton(
          label: l10n.commonCancel,
          variant: AppButtonVariant.text,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: l10n.commonDone,
          onPressed: () => Navigator.of(context).pop(
            AppPeriodSelection(range: _draft, preset: AppPeriodPreset.custom),
          ),
        ),
      ],
    );
  }
}
