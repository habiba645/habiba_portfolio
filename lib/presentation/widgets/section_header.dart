// presentation/widgets/section_header.dart

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';

class SectionHeader extends StatelessWidget {
  final String tag;
  final String title;
  final String? subtitle;

  const SectionHeader({super.key, required this.tag, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.teal.withOpacity(0.1),
            border: Border.all(color: AppColors.teal.withOpacity(0.25)),
            borderRadius: BorderRadius.circular(50),
          ),
          child: Text(tag.toUpperCase(), style: const TextStyle(
            fontFamily: 'Inter', fontSize: 11, fontWeight: FontWeight.w600,
            color: AppColors.teal, letterSpacing: 1.5,
          )),
        ).animate().fadeIn(duration: 500.ms),
        const SizedBox(height: 14),
        Text(title, style: tt.displaySmall?.copyWith(fontSize: 34))
            .animate().fadeIn(delay: 100.ms, duration: 600.ms).slideX(begin: -0.04),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          Text(subtitle!, style: tt.bodyLarge)
              .animate().fadeIn(delay: 200.ms, duration: 600.ms),
        ],
        const SizedBox(height: 8),
        Container(
          width: 44, height: 3,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [AppColors.teal, AppColors.purple]),
            borderRadius: BorderRadius.circular(2),
          ),
        ).animate().scaleX(delay: 300.ms, duration: 500.ms, alignment: Alignment.centerLeft),
      ],
    );
  }
}
