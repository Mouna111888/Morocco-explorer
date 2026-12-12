import 'package:flutter/material.dart';
import '../l10n/app_strings.dart';
import '../widgets/desert_scene.dart';
import '../widgets/language_button.dart';
import '../widgets/zellige.dart';
import 'main_shell.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  // Animation d'entrée (une seule fois)
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3400),
  )..forward();

  // Scintillement des étoiles (en boucle)
  late final AnimationController _twinkle = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  )..repeat();

  late final DesertPainter _scene =
      DesertPainter(intro: _intro, twinkle: _twinkle);

  @override
  void dispose() {
    _intro.dispose();
    _twinkle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LangBuilder(builder: _content);

  Widget _content(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF8E1B21), Color(0xFF3B0A0D)],
          ),
        ),
        child: Stack(
          children: [
            // Scène animée : lune, étoiles, minaret, dunes
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(painter: _scene),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: LanguageButton(color: kGold),
                    ),
                  ),
                  Expanded(
                    // Le contenu apparaît APRÈS la scène (à partir de 45 %)
                    child: AnimatedBuilder(
                      animation: _intro,
                      builder: (context, child) {
                        final v = const Interval(0.45, 1.0,
                                curve: Curves.easeOutCubic)
                            .transform(_intro.value);
                        return Opacity(
                          opacity: v,
                          child: Transform.translate(
                            offset: Offset(0, 40 * (1 - v)),
                            child: child,
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const AppLogo(size: 150),
                            const SizedBox(height: 28),
                            Text(
                              S.t('app_name'),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: kGold,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              S.t('welcome'),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 48),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: kGold,
                                foregroundColor: const Color(0xFF3B0A0D),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 40, vertical: 16),
                                shape: const StadiumBorder(),
                                elevation: 6,
                              ),
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const MainShell(),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.arrow_forward),
                              label: Text(
                                S.t('start'),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}