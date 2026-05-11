import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Logo: soft square + three circles (echo) — matches Figma.
class EchoLogo extends StatelessWidget {
  const EchoLogo({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.darkSurface : AppColors.lightPrimary;
    final dot = isDark ? AppColors.darkPrimary : Colors.white;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _Dot(d: size * 0.1, color: dot),
          SizedBox(height: size * 0.06),
          _Dot(d: size * 0.14, color: dot),
          SizedBox(height: size * 0.06),
          _Dot(d: size * 0.18, color: dot),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.d, required this.color});

  final double d;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: d,
      height: d,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
