import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../services/auth_service.dart';
import 'onboarding_screen.dart';
import 'login_screen.dart';

class IndexScreen extends StatefulWidget {
  final void Function(String role) onLogin;
  const IndexScreen({super.key, required this.onLogin});

  @override
  State<IndexScreen> createState() => _IndexScreenState();
}

class _IndexScreenState extends State<IndexScreen> {
  bool _showLogin   = false;
  bool _showOnboard = false;

  void _enter() {
    if (!AuthService.instance.hasOnboarded) {
      setState(() => _showOnboard = true);
    } else {
      setState(() => _showLogin = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_showOnboard) {
      return OnboardingScreen(onDone: (_) {
        setState(() { _showOnboard = false; _showLogin = true; });
      });
    }
    if (_showLogin) {
      return LoginScreen(onLogin: widget.onLogin);
    }

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: SafeArea(
        child: Column(children: [
          // Hero
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 20, 28, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const PTLogo(size: 28),
                  const SizedBox(height: 80),

                  // Big headline
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 44, fontWeight: FontWeight.w700,
                            letterSpacing: -0.04 * 44, height: 1.0,
                            color: AppColors.textPrimary,
                          ),
                          children: [
                            TextSpan(text: 'Treniraj\n'),
                            WidgetSpan(
                              child: _HighlightedWord('pametnije.'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    'Plan, progres i analitika — sve na jednom mestu. Za klijente i trenere.',
                    style: TextStyle(
                      fontSize: 14, color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Feature dots
                  ...[
                    ['Brz workout flow', 'Logovanje setova za 2 sekunde'],
                    ['Progres bez tabela', 'Vizuelno, na prvi pogled'],
                    ['Tvoj trener, blizu', 'Plan koji se menja s tobom'],
                  ].map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(children: [
                      Container(
                        width: 6, height: 6,
                        margin: const EdgeInsets.only(top: 2, right: 12),
                        decoration: const BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item[0], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                            Text(item[1], style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
                          ],
                        ),
                      ),
                    ]),
                  )),
                ],
              ),
            ),
          ),

          // CTA
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
            child: Column(children: [
              PTAccentButton(label: 'Započni', onTap: _enter, height: 52),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () => setState(() => _showLogin = true),
                child: const Text(
                  'Imaš nalog? Prijavi se',
                  style: TextStyle(fontSize: 12, color: AppColors.textTertiary),
                ),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _HighlightedWord extends StatelessWidget {
  final String text;
  const _HighlightedWord(this.text);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: -4, right: -4,
          top: 6, bottom: 0,
          child: Transform.rotate(
            angle: -0.017, // -1 deg
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
        Text(
          text,
          style: const TextStyle(
            fontSize: 44, fontWeight: FontWeight.w700,
            letterSpacing: -0.04 * 44, height: 1.0,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
