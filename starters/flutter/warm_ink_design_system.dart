// ============================================================================
// Warm Ink & Signal · Flutter 起始模板（Flutter 3.19+ / Material 3）
// 配套文档：DESIGN_LANGUAGE.md
// 用法：拷贝到 lib/design_system/warm_ink_design_system.dart，
//       在 MaterialApp 中设置 theme: DSTheme.light(), darkTheme: DSTheme.dark()
// ============================================================================

import 'package:flutter/material.dart';

// MARK: - 1. 品牌可覆盖项（新项目只改这里）

class DSBrandConfig {
  const DSBrandConfig._();

  static const Color accentPrimary = Color(0xFFE8F034);
  static const Color accentPressed = Color(0xFFD4DC1E);
  static const Color accentOn = Color(0xFF0E0E10);
  static const Color accentWashLight = Color(0xFFF5F7DB);
  static const Color accentWashDark = Color(0xFF292D12);

  /// 唯一展示字体；未配置字体资源时自动回退系统无衬线
  static const String displayFontFamily = 'Outfit';
}

// MARK: - 2. 间距、圆角与动效 Token

class DSSpace {
  const DSSpace._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double page = 20;
  static const double section = 24;
  static const double xl = 32;
}

class DSRadius {
  const DSRadius._();
  static const double media = 12;
  static const double icon = 16;
  static const double card = 20;
  static const double stage = 24;
  static const double sheet = 32;
}

class DSMotion {
  const DSMotion._();
  static const Duration press = Duration(milliseconds: 120);
  static const Duration snappy = Duration(milliseconds: 220);
  static const Duration settle = Duration(milliseconds: 320);
  static const Duration reduced = Duration(milliseconds: 200);

  static const Curve pressCurve = Curves.easeOut;
  static const Curve snappyCurve = Cubic(0.22, 1.0, 0.36, 1.0);
  static const Curve settleCurve = Cubic(0.16, 1.0, 0.3, 1.0);
}

// MARK: - 3. 语义化色彩 ThemeExtension

@immutable
class DSColors extends ThemeExtension<DSColors> {
  const DSColors({
    required this.bgCanvas,
    required this.bgWarm,
    required this.bgSurface,
    required this.bgSurfaceElevated,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.borderSubtle,
    required this.inkFill,
    required this.inkFillPressed,
    required this.accentPrimary,
    required this.accentPressed,
    required this.accentWash,
    required this.accentOn,
    required this.statusSuccess,
    required this.statusWarning,
    required this.statusDanger,
    required this.statusDangerWash,
    required this.surfaceNight,
    required this.surfaceNightElevated,
  });

  final Color bgCanvas;
  final Color bgWarm;
  final Color bgSurface;
  final Color bgSurfaceElevated;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color borderSubtle;
  final Color inkFill;
  final Color inkFillPressed;
  final Color accentPrimary;
  final Color accentPressed;
  final Color accentWash;
  final Color accentOn;
  final Color statusSuccess;
  final Color statusWarning;
  final Color statusDanger;
  final Color statusDangerWash;
  final Color surfaceNight;
  final Color surfaceNightElevated;

  static const DSColors light = DSColors(
    bgCanvas: Color(0xFFFFFFFF),
    bgWarm: Color(0xFFF4F3F0),
    bgSurface: Color(0xFFF4F2ED),
    bgSurfaceElevated: Color(0xFFEDECE8),
    textPrimary: Color(0xFF0E0E10),
    textSecondary: Color(0xFF5C5C63),
    textTertiary: Color(0xFF8E8E95),
    borderSubtle: Color(0x140E0E10),
    inkFill: Color(0xFF0E0E10),
    inkFillPressed: Color(0xFF5C5C63),
    accentPrimary: DSBrandConfig.accentPrimary,
    accentPressed: DSBrandConfig.accentPressed,
    accentWash: DSBrandConfig.accentWashLight,
    accentOn: DSBrandConfig.accentOn,
    statusSuccess: Color(0xFF1FA64A),
    statusWarning: Color(0xFFD98200),
    statusDanger: Color(0xFFC7362F),
    statusDangerWash: Color(0x1AC7362F),
    surfaceNight: Color(0xFF0B0B0C),
    surfaceNightElevated: Color(0xFF18181A),
  );

  static const DSColors dark = DSColors(
    bgCanvas: Color(0xFF0B0B0C),
    bgWarm: Color(0xFF1C1C1E),
    bgSurface: Color(0xFF1C1C1E),
    bgSurfaceElevated: Color(0xFF2C2C2E),
    textPrimary: Color(0xFFF5F5F7),
    textSecondary: Color(0xFFB5B5BC),
    textTertiary: Color(0xFF9C9CA6),
    borderSubtle: Color(0x1AF5F5F7),
    inkFill: Color(0xFF3A3A3C),
    inkFillPressed: Color(0xFF48484A),
    accentPrimary: DSBrandConfig.accentPrimary,
    accentPressed: DSBrandConfig.accentPressed,
    accentWash: DSBrandConfig.accentWashDark,
    accentOn: DSBrandConfig.accentOn,
    statusSuccess: Color(0xFF30D158),
    statusWarning: Color(0xFFFF9F0A),
    statusDanger: Color(0xFFFF453A),
    statusDangerWash: Color(0x29FF453A),
    surfaceNight: Color(0xFF0B0B0C),
    surfaceNightElevated: Color(0xFF18181A),
  );

  static DSColors of(BuildContext context) {
    return Theme.of(context).extension<DSColors>() ?? DSColors.light;
  }

  @override
  DSColors copyWith({Color? accentPrimary, Color? accentPressed, Color? accentWash, Color? accentOn}) {
    return DSColors(
      bgCanvas: bgCanvas,
      bgWarm: bgWarm,
      bgSurface: bgSurface,
      bgSurfaceElevated: bgSurfaceElevated,
      textPrimary: textPrimary,
      textSecondary: textSecondary,
      textTertiary: textTertiary,
      borderSubtle: borderSubtle,
      inkFill: inkFill,
      inkFillPressed: inkFillPressed,
      accentPrimary: accentPrimary ?? this.accentPrimary,
      accentPressed: accentPressed ?? this.accentPressed,
      accentWash: accentWash ?? this.accentWash,
      accentOn: accentOn ?? this.accentOn,
      statusSuccess: statusSuccess,
      statusWarning: statusWarning,
      statusDanger: statusDanger,
      statusDangerWash: statusDangerWash,
      surfaceNight: surfaceNight,
      surfaceNightElevated: surfaceNightElevated,
    );
  }

  @override
  DSColors lerp(ThemeExtension<DSColors>? other, double t) {
    if (other is! DSColors) return this;
    return DSColors(
      bgCanvas: Color.lerp(bgCanvas, other.bgCanvas, t)!,
      bgWarm: Color.lerp(bgWarm, other.bgWarm, t)!,
      bgSurface: Color.lerp(bgSurface, other.bgSurface, t)!,
      bgSurfaceElevated: Color.lerp(bgSurfaceElevated, other.bgSurfaceElevated, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      inkFill: Color.lerp(inkFill, other.inkFill, t)!,
      inkFillPressed: Color.lerp(inkFillPressed, other.inkFillPressed, t)!,
      accentPrimary: Color.lerp(accentPrimary, other.accentPrimary, t)!,
      accentPressed: Color.lerp(accentPressed, other.accentPressed, t)!,
      accentWash: Color.lerp(accentWash, other.accentWash, t)!,
      accentOn: Color.lerp(accentOn, other.accentOn, t)!,
      statusSuccess: Color.lerp(statusSuccess, other.statusSuccess, t)!,
      statusWarning: Color.lerp(statusWarning, other.statusWarning, t)!,
      statusDanger: Color.lerp(statusDanger, other.statusDanger, t)!,
      statusDangerWash: Color.lerp(statusDangerWash, other.statusDangerWash, t)!,
      surfaceNight: Color.lerp(surfaceNight, other.surfaceNight, t)!,
      surfaceNightElevated: Color.lerp(surfaceNightElevated, other.surfaceNightElevated, t)!,
    );
  }
}

// MARK: - 4. ThemeData 工厂

class DSTheme {
  const DSTheme._();

  static ThemeData light() => _build(Brightness.light, DSColors.light);
  static ThemeData dark() => _build(Brightness.dark, DSColors.dark);

  static ThemeData _build(Brightness brightness, DSColors colors) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.bgCanvas,
      dividerColor: colors.borderSubtle,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: colors.inkFill,
        onPrimary: Colors.white,
        secondary: colors.accentPrimary,
        onSecondary: colors.accentOn,
        error: colors.statusDanger,
        onError: Colors.white,
        surface: colors.bgCanvas,
        onSurface: colors.textPrimary,
      ),
      extensions: [colors],
    );
  }
}

// MARK: - 5. 核心组件：DisplayTitle / DSButton / DSChoiceRow

class DSDisplayTitle extends StatelessWidget {
  const DSDisplayTitle(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = DSColors.of(context);
    return Text(
      text,
      style: TextStyle(
        fontFamily: DSBrandConfig.displayFontFamily,
        fontSize: 34,
        fontWeight: FontWeight.w600,
        height: 1.15,
        letterSpacing: -0.68,
        color: c.textPrimary,
      ),
    );
  }
}

enum DSButtonKind { primary, secondary, tertiary, destructive }

class DSButton extends StatefulWidget {
  const DSButton({
    super.key,
    required this.title,
    this.icon,
    this.kind = DSButtonKind.primary,
    this.onPressed,
  });

  final String title;
  final IconData? icon;
  final DSButtonKind kind;
  final VoidCallback? onPressed;

  @override
  State<DSButton> createState() => _DSButtonState();
}

class _DSButtonState extends State<DSButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = DSColors.of(context);
    final enabled = widget.onPressed != null;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    final (bg, fg) = switch (widget.kind) {
      DSButtonKind.primary => (c.accentPrimary, c.accentOn),
      DSButtonKind.secondary => (c.inkFill, Colors.white),
      DSButtonKind.tertiary => (Colors.transparent, c.textPrimary),
      DSButtonKind.destructive => (c.statusDangerWash, c.statusDanger),
    };

    return GestureDetector(
      onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
      onTapUp: enabled
          ? (_) {
              setState(() => _pressed = false);
              widget.onPressed?.call();
            }
          : null,
      onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
      child: AnimatedScale(
        scale: (_pressed && !reduceMotion) ? 0.97 : 1.0,
        duration: reduceMotion ? DSMotion.reduced : DSMotion.press,
        curve: DSMotion.pressCurve,
        child: AnimatedOpacity(
          opacity: enabled ? (_pressed ? 0.9 : 1.0) : 0.4,
          duration: DSMotion.press,
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(9999),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                if (widget.icon != null) ...[
                  Icon(widget.icon, size: 20, color: fg),
                  const SizedBox(width: DSSpace.sm),
                ],
                Flexible(
                  child: Text(
                    widget.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DSChoiceRow extends StatelessWidget {
  const DSChoiceRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = DSColors.of(context);
    return Material(
      color: c.bgSurface,
      borderRadius: BorderRadius.circular(DSRadius.card),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(DSRadius.card),
        child: Padding(
          padding: const EdgeInsets.all(DSSpace.lg),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: c.bgCanvas,
                  borderRadius: BorderRadius.circular(DSRadius.icon),
                ),
                child: Icon(icon, size: 20, color: c.textPrimary),
              ),
              const SizedBox(width: DSSpace.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: c.textPrimary,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: TextStyle(fontSize: 15, color: c.textSecondary),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(Icons.chevron_right, size: 18, color: c.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}
