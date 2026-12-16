import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/circle_icon_button.dart';
import '../widgets/hills_illustration.dart';
import '../widgets/info_row.dart';
import '../widgets/pill_button.dart';
import 'session_player_screen.dart';

/// Écran 3 : détail d'un programme. Bannière de collines, feuille blanche
/// qui remonte par-dessus, liste « Ce que tu vas apprendre ».
class ProgramDetailScreen extends StatefulWidget {
  const ProgramDetailScreen({super.key});

  @override
  State<ProgramDetailScreen> createState() => _ProgramDetailScreenState();
}

class _ProgramDetailScreenState extends State<ProgramDetailScreen> {
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, c) {
                final bannerHeight = (c.maxHeight * 0.34).clamp(180.0, 300.0);
                const overlap = 28.0;
                return Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: bannerHeight,
                      child: const HillsIllustration(
                        sun: Offset(0.6, 0.36),
                        sunRadius: 0.13,
                      ),
                    ),
                    Positioned.fill(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            SizedBox(height: bannerHeight - overlap),
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: c.maxHeight - bannerHeight + overlap,
                              ),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.fromLTRB(24, 26, 24, 16),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius:
                                      BorderRadius.vertical(top: Radius.circular(28)),
                                ),
                                child: const _Body(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CircleIconButton(
                              icon: Icons.chevron_left,
                              tooltip: 'Retour',
                              onPressed: () => Navigator.of(context).maybePop(),
                            ),
                            CircleIconButton(
                              icon: _saved ? Icons.bookmark : Icons.bookmark_border,
                              tooltip: 'Enregistrer',
                              onPressed: () => setState(() => _saved = !_saved),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
            child: SafeArea(
              top: false,
              minimum: const EdgeInsets.only(bottom: 16),
              child: PillButton(
                label: 'Commencer le programme  •  Gratuit',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SessionPlayerScreen()),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(programTitle, style: AppText.serif(30, height: 1.12)),
        const SizedBox(height: 12),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            Text(programMeta.toUpperCase(), style: AppText.label(size: 10.5)),
            Text('•', style: AppText.label(size: 10.5)),
            const Icon(Icons.star, size: 13, color: AppColors.ink),
            Text(programRating, style: AppText.sans(11.5, color: AppColors.muted)),
          ],
        ),
        const SizedBox(height: 16),
        Text(programDescription, style: AppText.sans(13, color: AppColors.muted, height: 1.55)),
        const SizedBox(height: 22),
        Text('Ce que tu vas apprendre', style: AppText.sans(15, weight: FontWeight.w600)),
        const SizedBox(height: 14),
        for (final item in programLearnings) InfoRow(icon: item.icon, text: item.text),
      ],
    );
  }
}
