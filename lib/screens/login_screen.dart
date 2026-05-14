import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../theme/app_tokens.dart';
import '../widgets/common.dart';
import '../services/api_service.dart';
import '../services/api_errors.dart';
import '../services/auth_service.dart';
import '../models/user.dart';
import 'auth/register_screen.dart';
import 'complete_profile_screen.dart';

class LoginScreen extends StatefulWidget {
  final void Function(String role) onLogin;
  const LoginScreen({super.key, required this.onLogin});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email    = TextEditingController();
  final _password = TextEditingController();
  late final TapGestureRecognizer _registerRecognizer;
  bool _showPass = false;
  bool _loading  = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _registerRecognizer = TapGestureRecognizer()
      ..onTap = () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const RegisterScreen()));
  }

  Future<void> _login() async {
    final email = _email.text.trim();
    final pass  = _password.text;
    if (email.isEmpty || pass.isEmpty) {
      setState(() => _error = 'Unesi email i lozinku.');
      return;
    }
    setState(() { _loading = true; _error = null; });
    try {
      final data         = await ApiService.instance.login(email, pass);
      final token        = data['token']        as String;
      final refreshToken = data['refreshToken'] as String?;
      final user         = data['user']         as Map<String, dynamic>;
      final role         = User.normalizeRole(user['role'] as String? ?? '');
      final mustChange   = user['mustChangePassword'] as bool? ?? false;
      final fullName     = user['fullName']     as String? ?? '';
      final userId       = (user['id']          as num?)?.toInt();

      await AuthService.instance.saveAuth(
        token: token, role: role, refreshToken: refreshToken,
        fullName: fullName, userId: userId,
      );

      if (!mounted) return;
      if (mustChange) {
        Navigator.of(context).pushReplacement(MaterialPageRoute(
          builder: (_) => CompleteProfileScreen(
            tempPassword: pass,
            onDone: () => widget.onLogin(role),
          ),
        ));
      } else {
        widget.onLogin(role);
      }
    } catch (e) {
      setState(() { _error = friendlyError(e); _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(0, 24, 0, 32),
            children: [
              const PTLogo(size: 32),
              const SizedBox(height: 32),

              const Text(
                'Dobrodošao',
                style: TextStyle(
                  fontSize: 30, fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary, letterSpacing: -0.03 * 30,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Prijavi se da nastaviš trening.',
                style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 32),

              // Email
              const Text('EMAIL',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600, letterSpacing: 0.04 * 11)),
              const SizedBox(height: 8),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(hintText: 'ti@example.com'),
              ),
              const SizedBox(height: 16),

              // Password
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('LOZINKA',
                  style: TextStyle(fontSize: 11, color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600, letterSpacing: 0.04 * 11)),
                GestureDetector(
                  onTap: () {},
                  child: const Text('Zaboravljena?',
                    style: TextStyle(fontSize: 12, color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600)),
                ),
              ]),
              const SizedBox(height: 8),
              TextField(
                controller: _password,
                obscureText: !_showPass,
                onSubmitted: (_) => _login(),
                decoration: InputDecoration(
                  hintText: '••••••••',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _showPass ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      size: 18, color: AppColors.textTertiary,
                    ),
                    onPressed: () => setState(() => _showPass = !_showPass),
                  ),
                ),
              ),
              const SizedBox(height: 8 + 16),

              if (_error != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.danger.withValues(alpha: 0.08),
                    border: Border.all(color: AppColors.danger.withValues(alpha: 0.25)),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Text(_error!,
                    style: const TextStyle(fontSize: 13, color: AppColors.danger)),
                ),
                const SizedBox(height: 12),
              ],

              PTAccentButton(
                label: 'Prijavi se',
                onTap: _login,
                loading: _loading,
                height: 52,
              ),
              const SizedBox(height: 20),

              Row(children: [
                const Expanded(child: Divider(color: AppColors.borderSubtle)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'ILI',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 11, color: AppColors.textTertiary, letterSpacing: 1.2,
                    ),
                  ),
                ),
                const Expanded(child: Divider(color: AppColors.borderSubtle)),
              ]),
              const SizedBox(height: 16),

              Center(
                child: Text.rich(TextSpan(
                  style: const TextStyle(fontSize: 13, color: AppColors.textTertiary),
                  children: [
                    const TextSpan(text: 'Nemaš nalog? '),
                    TextSpan(
                      text: 'Registruj se',
                      style: const TextStyle(
                        color: AppColors.textPrimary, fontWeight: FontWeight.w700,
                      ),
                      recognizer: _registerRecognizer,
                    ),
                  ],
                )),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _registerRecognizer.dispose();
    super.dispose();
  }
}
