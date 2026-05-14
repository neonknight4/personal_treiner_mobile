import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// PT design uses a single unified palette for all roles.
// Role distinction is expressed through content (tabs, features), not color.
class RoleColors {
  final Color bg0, bg1, bg2, bg3, bg4;
  final Color borderSubtle, borderDefault, borderStrong;
  final Color textPrimary, textSecondary, textTertiary, textQuaternary, textInverse;
  final Color accent, accentSoft, accentBorder, accentText, accentDark;
  final Color success, warning, danger;

  const RoleColors._({
    required this.bg0, required this.bg1, required this.bg2,
    required this.bg3, required this.bg4,
    required this.borderSubtle, required this.borderDefault, required this.borderStrong,
    required this.textPrimary, required this.textSecondary,
    required this.textTertiary, required this.textQuaternary, required this.textInverse,
    required this.accent, required this.accentSoft,
    required this.accentBorder, required this.accentText, required this.accentDark,
    required this.success, required this.warning, required this.danger,
  });

  static const RoleColors pt = RoleColors._(
    bg0: AppColors.bg0,
    bg1: AppColors.bg1,
    bg2: AppColors.bg2,
    bg3: AppColors.bg3,
    bg4: AppColors.bg4,
    borderSubtle:  AppColors.borderSubtle,
    borderDefault: AppColors.borderDefault,
    borderStrong:  AppColors.borderStrong,
    textPrimary:    AppColors.textPrimary,
    textSecondary:  AppColors.textSecondary,
    textTertiary:   AppColors.textTertiary,
    textQuaternary: AppColors.textQuaternary,
    textInverse:    AppColors.textInverse,
    accent:       AppColors.accent,
    accentSoft:   AppColors.accentSoft,
    accentBorder: AppColors.accentBorder,
    accentText:   AppColors.accentText,
    accentDark:   AppColors.accentDark,
    success: AppColors.success,
    warning: AppColors.warning,
    danger:  AppColors.danger,
  );

  static RoleColors forRole(String role) => pt;
}

class RoleColorsProvider extends InheritedWidget {
  final RoleColors colors;
  final String role;

  const RoleColorsProvider({
    super.key,
    required this.colors,
    required this.role,
    required super.child,
  });

  static RoleColors of(BuildContext context) {
    final p = context.dependOnInheritedWidgetOfExactType<RoleColorsProvider>();
    assert(p != null, 'RoleColorsProvider not found in widget tree');
    return p!.colors;
  }

  static String roleOf(BuildContext context) {
    final p = context.dependOnInheritedWidgetOfExactType<RoleColorsProvider>();
    return p?.role ?? 'user';
  }

  @override
  bool updateShouldNotify(RoleColorsProvider old) => old.role != role;
}
