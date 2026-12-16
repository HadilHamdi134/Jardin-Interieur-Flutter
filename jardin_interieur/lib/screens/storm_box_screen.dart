import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/pill_button.dart';
import '../widgets/screen_title.dart';
import 'breathing_screen.dart';

enum StormStage { writing, reading, burning, done }

class StormBoxScreen extends StatefulWidget {
  const StormBoxScreen({super.key});

  @override
  State<StormBoxScreen> createState() => _StormBoxScreenState();
}

class _StormBoxScreenState extends State<StormBoxScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  late final AnimationController _anim;
  StormStage _stage = StormStage.writing;
  String _burningText = '';

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    );
    _anim.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() {
          _stage = StormStage.done;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _anim.dispose();
    super.dispose();
  }

  void _toReading() {
    if (_controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Écris d'abord ce qui t'inquiète ✍️")),
      );
      return;
    }
    setState(() {
      _stage = StormStage.reading;
    });
  }

  void _burn() {
    // Le texte n'est JAMAIS sauvegardé : on le garde juste pour l'animation.
    _burningText = _controller.text.trim();
    _controller.clear();
    setState(() {
      _stage = StormStage.burning;
    });
    _anim.forward(from: 0);
  }

  void _reset() {
    _anim.reset();
    _burningText = '';
    setState(() {
      _stage = StormStage.writing;
    });
  }

  TextStyle get _light => AppText.sans(14.5, color: Colors.white, height: 1.55);
  TextStyle get _soft =>
      AppText.sans(13.5, color: Colors.white.withValues(alpha: 0.75), height: 1.55);

  Widget _writing() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      children: [
        Text('Vide ta tête\navant de dormir 🌙',
            style: AppText.serif(32, color: Colors.white, height: 1.12)),
        const SizedBox(height: 10),
        Text("Écris tout ce qui t'inquiète. Rien ne sera gardé.", style: _soft),
        const SizedBox(height: 18),
        TextField(
          controller: _controller,
          maxLines: 8,
          style: _light,
          cursorColor: Colors.white,
          decoration: InputDecoration(
            hintText: "Ce qui m'inquiète ce soir...",
            hintStyle: AppText.sans(14.5, color: Colors.white.withValues(alpha: 0.5)),
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.1),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.25)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: Colors.white70, width: 1.4),
            ),
          ),
        ),
        const SizedBox(height: 18),
        PillButton(
          label: 'Relire',
          leadingIcon: Icons.visibility_outlined,
          light: true,
          onPressed: _toReading,
        ),
      ],
    );
  }

  Widget _reading() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      children: [
        Text('Relis tes mots calmement', style: AppText.serif(30, color: Colors.white)),
        const SizedBox(height: 8),
        Text('Ils sont prêts à partir 🌊', style: _soft),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
          ),
          child: Text(_controller.text, style: _light),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white54),
                  minimumSize: const Size(48, 56),
                ),
                onPressed: () => setState(() => _stage = StormStage.writing),
                child: const Text('Modifier'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: PillButton(
                label: 'Brûler',
                leadingIcon: Icons.local_fire_department_outlined,
                light: true,
                onPressed: _burn,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Animation : le papier brûle (0 -> 40 %) puis est jeté à la mer (40 -> 100 %).
  Widget _burning() {
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) {
        final t = _anim.value;
        final burnT = (t / 0.4).clamp(0.0, 1.0).toDouble();
        final flyT = ((t - 0.4) / 0.6).clamp(0.0, 1.0).toDouble();
        final alignment = Alignment.lerp(
          const Alignment(0, -0.6),
          const Alignment(0.5, 0.85),
          Curves.easeIn.transform(flyT),
        )!;

        return Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 140,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF6E94A8), Color(0xFF2B4C63)],
                  ),
                ),
                child: const Center(
                  child: Text('🌊 🌊 🌊 🌊 🌊', style: TextStyle(fontSize: 30)),
                ),
              ),
            ),
            Align(
              alignment: alignment,
              child: Opacity(
                opacity: (1 - flyT * 0.9).clamp(0.0, 1.0).toDouble(),
                child: Transform.scale(
                  scale: 1 - 0.6 * flyT,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Opacity(
                        opacity: burnT,
                        child: const Text('🔥', style: TextStyle(fontSize: 40)),
                      ),
                      Container(
                        width: 240,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Color.lerp(
                              AppColors.cream, const Color(0xFFE59A6B), burnT),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _burningText,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.sans(14),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _done() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🌊', style: TextStyle(fontSize: 60)),
            const SizedBox(height: 16),
            Text(
              'Tes soucis sont partis\navec la vague.',
              textAlign: TextAlign.center,
              style: AppText.serif(28, color: Colors.white, height: 1.2),
            ),
            const SizedBox(height: 10),
            Text('Prends un moment pour respirer avant de dormir.',
                textAlign: TextAlign.center, style: _soft),
            const SizedBox(height: 26),
            PillButton(
              label: 'Faire un exercice de respiration',
              leadingIcon: Icons.air,
              light: true,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BreathingScreen()),
                );
              },
            ),
            const SizedBox(height: 6),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                minimumSize: const Size(48, 48),
              ),
              onPressed: _reset,
              child: const Text('Nouvelle boîte à tempêtes'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    switch (_stage) {
      case StormStage.writing:
        body = _writing();
        break;
      case StormStage.reading:
        body = _reading();
        break;
      case StormStage.burning:
        body = _burning();
        break;
      case StormStage.done:
        body = _done();
        break;
    }
    return Scaffold(
      backgroundColor: AppColors.nightTop,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.nightTop, AppColors.nightBottom],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              ScreenTitle(
                label: 'Boîte à tempêtes',
                showBack: true,
                color: Colors.white,
              ),
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }
}
