import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

class StartHighlightsSection extends StatelessWidget {
  const StartHighlightsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return AppGroupedCard(
      divided: false,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s24,
        vertical: AppSpacing.s12,
      ),
      children: [
        for (final item in _highlights)
          AppListRow(
            title: item.label,
            leading: AppIconBadge(tone: item.tone, icon: item.icon),
          ),
      ],
    );
  }
}

class _Highlight {
  const _Highlight(this.tone, this.icon, this.label);

  final AppBadgeTone tone;
  final AppIconName icon;
  final String label;
}

const List<_Highlight> _highlights = [
  _Highlight(AppBadgeTone.energy, AppIconName.bolt, 'Hitung BMR & TDEE'),
  _Highlight(AppBadgeTone.food, AppIconName.forkKnife, 'Catat makanan cepat'),
  _Highlight(AppBadgeTone.weight, AppIconName.scaleMassFill, 'Pantau berat badan'),
];
