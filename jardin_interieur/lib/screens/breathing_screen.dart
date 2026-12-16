import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/pill_button.dart';
import '../widgets/screen_title.dart';

class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller; // anime le cercle
  Timer? _timer; // décompte chaque seconde
  int _minutes = 1;
  int _secondsLeft = 60;
  bool _running = false;
  String _phaseText = 'Prêt ?';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    // forward = le cercle grandit (inspire), reverse = il rétrécit (expire)
    _controller.addStatusListener((status) {
      if (!_running || !mounted) return;
      if (status == AnimationStatus.forward) {
        setState(() {
          _phaseText = 'Inspire…';
        });
      } else if (status == AnimationStatus.reverse) {
        setState(() {
          _phaseText = 'Expire…';
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _start() {
    setState(() {
      _running = true;
      _secondsLeft = _minutes * 60;
    });
    _controller.repeat(reverse: true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        _secondsLeft--;
      });
      if (_secondsLeft <= 0) {
        _stop(finished: true);
      }
    });
  }

  void _stop({bool finished = false}) {
    _timer?.cancel();
    _controller.stop();
    setState(() {
      _running = false;
      _phaseText = finished ? 'Bravo, bien respiré 🌿' : 'Prêt ?';
      _secondsLeft = _minutes * 60;
    });
    _controller.reset();
  }

  String _format(int s) {
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final sec = (s % 60).toString().padLeft(2, '0');
    return '$m:$sec';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            const ScreenTitle(label: 'Respiration', showBack: true),
            Expanded(
              child: LayoutBuilder(
                builder: (context, c) => SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: c.maxHeight),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Inspire 4 secondes, expire 4 secondes. Suis le cercle.',
                          textAlign: TextAlign.center,
                          style: AppText.sans(13.5, color: AppColors.muted, height: 1.5),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          children: [1, 2, 3, 5].map((m) {
                            return ChoiceChip(
                              label: Text('$m min'),
                              selected: _minutes == m,
                              labelStyle: AppText.sans(
                                13,
                                color: _minutes == m ? Colors.white : AppColors.ink,
                              ),
                              onSelected: _running
                                  ? null
                                  : (_) {
                                      setState(() {
                                        _minutes = m;
                                        _secondsLeft = m * 60;
                                      });
                                    },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 260,
                          child: Center(
                            child: AnimatedBuilder(
                              animation: _controller,
                              builder: (context, child) {
                                final v = Curves.easeInOut.transform(_controller.value);
                                final size = 130 + 130 * v;
                                return Container(
                                  width: size,
                                  height: size,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.sage.withValues(alpha: 0.5 + 0.5 * v),
                                    border: Border.all(color: AppColors.forest, width: 2),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(_phaseText, style: AppText.serif(30)),
                        const SizedBox(height: 6),
                        Text(
                          _format(_secondsLeft),
                          style: AppText.sans(22, weight: FontWeight.w500, color: AppColors.muted),
                        ),
                        const SizedBox(height: 24),
                        PillButton(
                          label: _running ? 'Arrêter' : 'Commencer',
                          leadingIcon: _running ? Icons.stop : Icons.play_arrow,
                          onPressed: () => _running ? _stop() : _start(),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
