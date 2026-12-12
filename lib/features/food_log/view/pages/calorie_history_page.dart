import 'package:calorify/features/food_log/logic/calorie_history_bounds.dart';
import 'package:calorify/features/food_log/view_model/calorie_history_view_model.dart';
import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../sections/calorie_history_chart_card.dart';
import '../sections/calorie_history_daily_card.dart';
import '../sections/calorie_history_day_card.dart';
import '../sections/calorie_history_header.dart';
import '../sections/calorie_history_month_switcher.dart';

const _rangeLabels = ['Hari', 'Minggu', 'Bulan'];

class CalorieHistoryPage extends StatelessWidget {
  const CalorieHistoryPage({
    super.key,
    required this.model,
    required this.onBack,
  });

  final CalorieHistoryViewModel model;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: model,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.canvas,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _backBar(),
              Expanded(child: _body()),
            ],
          ),
        );
      },
    );
  }

  Widget _backBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s8,
        AppSpacing.s40,
        AppSpacing.s8,
        0,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: AppNavIconAction(
          icon: AppIconName.chevronLeft,
          color: AppColors.textPrimary,
          onPressed: onBack,
        ),
      ),
    );
  }

  Widget _body() {
    final gap = model.showsDayList ? AppSpacing.s16 : AppSpacing.s12;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s4,
        AppSpacing.s20,
        AppSpacing.s16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CalorieHistoryHeader(model: model),
          SizedBox(height: gap),
          AppSegmentedPill(
            options: _rangeLabels,
            selectedIndex: model.range.index,
            onChanged: _onRange,
          ),
          SizedBox(height: gap),
          if (model.showsDayList)
            CalorieHistoryDayCard(model: model)
          else
            _period(),
        ],
      ),
    );
  }

  Widget _period() {
    return Column(
      children: [
        if (model.range == CalorieHistoryRange.month)
          CalorieHistoryMonthSwitcher(
            title: model.monthTitle,
            onPrevious: () => model.shiftMonth(-1),
            onNext: () => model.shiftMonth(1),
            canGoNext: model.canGoNextMonth,
          ),
        if (model.range == CalorieHistoryRange.month)
          const SizedBox(height: AppSpacing.s12),
        CalorieHistoryChartCard(model: model),
        const SizedBox(height: AppSpacing.s12),
        CalorieHistoryDailyCard(model: model, onOpenDay: model.openDay),
      ],
    );
  }

  Future<void> _onRange(int index) async {
    model.selectRange(CalorieHistoryRange.values[index]);
    await model.reload();
  }
}
