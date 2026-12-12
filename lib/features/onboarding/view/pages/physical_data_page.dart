import 'package:calorify/shared/design/design.dart';
import 'package:material_ui/material_ui.dart';

import '../../logic/physical_data_input.dart';
import '../../view_model/physical_data_view_model.dart';
import '../sections/physical_data_form.dart';
import '../sections/start_bottom_action.dart';

class PhysicalDataPage extends StatefulWidget {
  const PhysicalDataPage({
    super.key,
    required this.onBack,
    required this.onContinue,
  });

  final VoidCallback onBack;
  final ValueChanged<PhysicalDataDraft> onContinue;

  @override
  State<PhysicalDataPage> createState() => _PhysicalDataPageState();
}

class _PhysicalDataPageState extends State<PhysicalDataPage> {
  final _model = PhysicalDataViewModel();

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _model,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.canvas,
          body: Column(
            children: [
              _backBar(),
              Expanded(child: _body()),
              StartBottomAction(label: 'Lanjut', onStart: _continue),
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
        AppSpacing.s48,
        AppSpacing.s24,
        AppSpacing.s8,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: AppNavIconAction(
          icon: AppIconName.chevronLeft,
          color: AppColors.textPrimary,
          onPressed: widget.onBack,
        ),
      ),
    );
  }

  Widget _body() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s20,
        AppSpacing.s16,
        AppSpacing.s20,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppH1('Data fisik'),
          const SizedBox(height: AppSpacing.s24),
          PhysicalDataForm(model: _model),
          if (_model.errorMessage != null) _error(_model.errorMessage!),
        ],
      ),
    );
  }

  Widget _error(String message) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.s8),
      child: Text(
        message,
        style: AppTextStyles.subhead(color: AppColors.summary),
      ),
    );
  }

  void _continue() {
    final draft = _model.readDraft();
    if (draft == null) return;
    widget.onContinue(draft);
  }
}
