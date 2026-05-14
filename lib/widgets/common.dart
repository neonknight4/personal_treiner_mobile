import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/app_tokens.dart';
import 'role_colors.dart';

// ─────────────────────────────────────────────
// PTLogo — kettlebell-inspired logo mark
// ─────────────────────────────────────────────
class PTLogo extends StatelessWidget {
  final double size;
  final bool dark;
  const PTLogo({super.key, this.size = 28, this.dark = false});

  @override
  Widget build(BuildContext context) {
    final color = dark ? AppColors.textInverse : AppColors.textPrimary;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      SizedBox(
        width: size, height: size,
        child: CustomPaint(painter: _LogoPainter(color: color)),
      ),
      const SizedBox(width: 10),
      Text(
        'peak',
        style: TextStyle(
          fontSize: size * 0.54, fontWeight: FontWeight.w700,
          letterSpacing: -0.02 * size, color: color, height: 1,
        ),
      ),
    ]);
  }
}

class _LogoPainter extends CustomPainter {
  final Color color;
  _LogoPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = color;
    final a = Paint()..color = AppColors.accent;
    // left weight
    canvas.drawRRect(RRect.fromLTRBR(4, 11, 7, 17, const Radius.circular(1)), p);
    // right weight
    canvas.drawRRect(RRect.fromLTRBR(21, 11, 24, 17, const Radius.circular(1)), p);
    // bar
    canvas.drawRRect(RRect.fromLTRBR(8, 13, 20, 15, const Radius.circular(1)), p);
    // center circle (accent)
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 5, a);
  }

  @override
  bool shouldRepaint(_LogoPainter old) => old.color != color;
}

// ─────────────────────────────────────────────
// SectionLabel — uppercase mono label
// ─────────────────────────────────────────────
class SectionLabel extends StatelessWidget {
  final String label;
  final Color? color;
  final EdgeInsets padding;
  const SectionLabel(
    this.label, {
    super.key,
    this.color,
    this.padding = const EdgeInsets.fromLTRB(20, 20, 20, 8),
  });

  @override
  Widget build(BuildContext context) {
    final c = RoleColorsProvider.of(context);
    return Padding(
      padding: padding,
      child: Text(
        label.toUpperCase(),
        style: AppType.monoLabel.copyWith(color: color ?? c.textTertiary),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SectionHeader — kept for backwards compat
// ─────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String label;
  final EdgeInsets padding;
  const SectionHeader(this.label, {
    super.key,
    this.padding = const EdgeInsets.fromLTRB(20, 20, 20, 10),
  });

  @override
  Widget build(BuildContext context) => SectionLabel(label, padding: padding);
}

// ─────────────────────────────────────────────
// PTTag — pill tag / badge
// ─────────────────────────────────────────────
class PTTag extends StatelessWidget {
  final Widget child;
  final Color? bg;
  final Color? color;
  const PTTag({super.key, required this.child, this.bg, this.color});

  factory PTTag.text(String text, {Color? bg, Color? color}) => PTTag(
    bg: bg, color: color,
    child: Text(text),
  );

  factory PTTag.accent(String text) => PTTag(
    bg: AppColors.accentSoft,
    color: AppColors.accentText,
    child: Text(text),
  );

  @override
  Widget build(BuildContext context) {
    final c = RoleColorsProvider.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg ?? c.bg3,
        borderRadius: AppRadius.tag,
      ),
      child: DefaultTextStyle(
        style: TextStyle(
          fontSize: 11, fontWeight: FontWeight.w500,
          color: color ?? c.textSecondary,
          letterSpacing: 0.01,
        ),
        child: child,
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PTCard — white card with subtle border
// ─────────────────────────────────────────────
class PTCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final BorderRadius? radius;
  final bool dashed;

  const PTCard({
    super.key,
    required this.child,
    this.padding,
    this.radius,
    this.dashed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: radius ?? AppRadius.card,
        border: dashed
            ? Border.all(color: AppColors.borderDefault, style: BorderStyle.solid)
            : Border.all(color: AppColors.borderSubtle),
      ),
      child: child,
    );
  }
}

// Alias for backward compatibility
typedef SurfaceCard = PTCard;

// ─────────────────────────────────────────────
// PTStat — big number + label card
// ─────────────────────────────────────────────
class PTStat extends StatelessWidget {
  final String label;
  final String value;
  final String? unit;
  final String? sub;
  final Color? dot;

  const PTStat({
    super.key,
    required this.label,
    required this.value,
    this.unit,
    this.sub,
    this.dot,
  });

  @override
  Widget build(BuildContext context) {
    return PTCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(children: [
            if (dot != null) ...[
              Container(
                width: 5, height: 5,
                decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
              ),
              const SizedBox(width: 4),
            ],
            Flexible(
              child: Text(
                label.toUpperCase(),
                style: AppType.monoTiny.copyWith(color: AppColors.textTertiary),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ]),
          const SizedBox(height: 8),
          Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 28, fontWeight: FontWeight.w600,
                color: AppColors.textPrimary, letterSpacing: -0.03 * 28,
              ),
            ),
            if (unit != null) ...[
              const SizedBox(width: 4),
              Text(unit!, style: AppType.monoTiny.copyWith(color: AppColors.textTertiary)),
            ],
          ]),
          if (sub != null) ...[
            const SizedBox(height: 4),
            Text(sub!, style: AppType.monoTiny.copyWith(color: AppColors.textTertiary)),
          ],
        ],
      ),
    );
  }
}

// Alias
typedef StatCard = PTStat;

// ─────────────────────────────────────────────
// PTProgress — mini progress bar
// ─────────────────────────────────────────────
class PTProgress extends StatelessWidget {
  final double value;
  final double max;
  final Color? color;
  final double height;
  const PTProgress({
    super.key,
    required this.value,
    this.max = 100,
    this.color,
    this.height = 6,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (value / max).clamp(0.0, 1.0);
    return ClipRRect(
      borderRadius: AppRadius.tag,
      child: Stack(children: [
        Container(height: height, color: AppColors.bg3),
        FractionallySizedBox(
          widthFactor: pct,
          child: Container(height: height, color: color ?? AppColors.accent),
        ),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// InitialsAvatar — square rounded avatar
// ─────────────────────────────────────────────
class InitialsAvatar extends StatelessWidget {
  final String name;
  final double size;
  final bool accent;

  const InitialsAvatar({
    super.key,
    required this.name,
    this.size = 36,
    this.accent = false,
  });

  @override
  Widget build(BuildContext context) {
    final initials = name
        .split(' ')
        .map((p) => p.isNotEmpty ? p[0] : '')
        .take(2)
        .join()
        .toUpperCase();
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: accent ? AppColors.accent : AppColors.bg3,
        border: Border.all(color: AppColors.borderSubtle),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            fontSize: size * 0.32,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ListRow — card list item row
// ─────────────────────────────────────────────
class ListRow extends StatelessWidget {
  final String headline;
  final String? supporting;
  final Widget? leading;
  final Widget? trailing;
  final bool last;
  final VoidCallback? onTap;

  const ListRow({
    super.key,
    required this.headline,
    this.supporting,
    this.leading,
    this.trailing,
    this.last = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: last ? const BorderRadius.vertical(bottom: Radius.circular(AppRadius.lg))
                         : BorderRadius.zero,
      child: Container(
        padding: AppSpacing.listRowPadding,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: last ? Colors.transparent : AppColors.borderSubtle,
            ),
          ),
        ),
        child: Row(children: [
          if (leading != null) ...[leading!, const SizedBox(width: 12)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  headline,
                  style: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (supporting != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    supporting!,
                    style: const TextStyle(fontSize: 11, color: AppColors.textTertiary),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null)
            trailing!
          else
            const Icon(Icons.chevron_right, size: 16, color: AppColors.textTertiary),
        ]),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// StatusDot — colored dot + label
// ─────────────────────────────────────────────
class StatusDot extends StatelessWidget {
  final Color color;
  final String label;
  const StatusDot({super.key, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: 5, height: 5,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      const SizedBox(width: 5),
      Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textTertiary)),
    ]);
  }
}

// alias
typedef StatusBadge = StatusDot;

// ─────────────────────────────────────────────
// EmptyState
// ─────────────────────────────────────────────
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 44, height: 44,
          decoration: BoxDecoration(
            color: AppColors.bg3,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Icon(icon, size: 20, color: AppColors.textTertiary),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, color: AppColors.textTertiary),
        ),
      ]),
    );
  }
}

// ─────────────────────────────────────────────
// PTAccentButton — lime CTA button
// ─────────────────────────────────────────────
class PTAccentButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool loading;
  final double height;
  const PTAccentButton({
    super.key,
    required this.label,
    this.onTap,
    this.loading = false,
    this.height = 52,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: loading ? null : onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(AppRadius.md),
          boxShadow: AppShadow.accentGlow,
        ),
        child: Center(
          child: loading
              ? const SizedBox(
                  width: 20, height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.textPrimary,
                  ),
                )
              : Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary, letterSpacing: -0.01,
                  ),
                ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PTPrimaryButton — black CTA button
// ─────────────────────────────────────────────
class PTPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool loading;
  final double height;
  const PTPrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.loading = false,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: loading ? null : onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.textPrimary,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Center(
          child: loading
              ? const SizedBox(
                  width: 20, height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.textInverse),
                )
              : Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600,
                    color: AppColors.textInverse,
                  ),
                ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PTGhostButton — outlined ghost button
// ─────────────────────────────────────────────
class PTGhostButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color? color;
  final double height;
  const PTGhostButton({
    super.key,
    required this.label,
    this.onTap,
    this.color,
    this.height = 44,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = color ?? AppColors.textPrimary;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(color: AppColors.borderDefault),
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13, fontWeight: FontWeight.w500, color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SearchField — consistent search input
// ─────────────────────────────────────────────
class SearchField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  const SearchField({super.key, this.controller, this.hint = 'Pretraži...', this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: AppColors.bg1,
        border: Border.all(color: AppColors.borderSubtle),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(fontSize: 13, color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 13, color: AppColors.textTertiary),
          prefixIcon: const Icon(Icons.search, size: 16, color: AppColors.textTertiary),
          border: InputBorder.none,
          filled: false,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// FilterChips — pill filter tabs
// ─────────────────────────────────────────────
class FilterChipBar extends StatelessWidget {
  final List<String> options;
  final String selected;
  final ValueChanged<String> onChanged;
  final EdgeInsets padding;

  const FilterChipBar({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.padding = const EdgeInsets.fromLTRB(20, 0, 20, 14),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36 + padding.top + padding.bottom,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: padding,
        itemCount: options.length,
        separatorBuilder: (_, __) => const SizedBox(width: 5),
        itemBuilder: (context, i) {
          final opt = options[i];
          final sel = opt == selected;
          return GestureDetector(
            onTap: () => onChanged(opt),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: sel ? AppColors.textPrimary : AppColors.bg1,
                border: Border.all(
                  color: sel ? AppColors.textPrimary : AppColors.borderSubtle,
                ),
                borderRadius: AppRadius.tag,
              ),
              child: Text(
                opt,
                style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w600,
                  color: sel ? AppColors.textInverse : AppColors.textSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
