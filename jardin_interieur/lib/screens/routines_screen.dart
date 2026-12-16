import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/screen_title.dart';
import 'habits_screen.dart';
import 'journal_screen.dart';

/// Onglet Routines : le journal quotidien et les habitudes du jour.
class RoutinesScreen extends StatefulWidget {
  const RoutinesScreen({super.key});

  @override
  State<RoutinesScreen> createState() => _RoutinesScreenState();
}

class _RoutinesScreenState extends State<RoutinesScreen> {
  int _tab = 0; // 0 = journal, 1 = habitudes

  @override
  Widget build(BuildContext context) {
    return GreenPage(
      child: Column(
        children: [
          ScreenTitle(label: _tab == 0 ? 'Journal quotidien' : 'Habitudes du jour'),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Row(
              children: [
                Expanded(child: _Segment(label: 'Journal', selected: _tab == 0, onTap: () => setState(() => _tab = 0))),
                const SizedBox(width: 8),
                Expanded(child: _Segment(label: 'Habitudes', selected: _tab == 1, onTap: () => setState(() => _tab = 1))),
              ],
            ),
          ),
          Expanded(
            child: _tab == 0 ? const JournalView() : const HabitsView(),
          ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _Segment({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.forest : Colors.white.withValues(alpha: 0.45),
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 44,
            child: Center(
              child: Text(
                label,
                style: AppText.sans(
                  13.5,
                  weight: FontWeight.w600,
                  color: selected ? Colors.white : AppColors.forest,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
