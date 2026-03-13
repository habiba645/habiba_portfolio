// presentation/widgets/about_section.dart
// Section 2: Professional Summary + Education timeline

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/providers/scroll_provider.dart';
import 'section_header.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      key: SectionKeys.about,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 60, vertical: 100),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: isMobile
              ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _ProfileCard(), const SizedBox(height: 48), _TextContent()])
              : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(flex: 3, child: _TextContent()),
                  const SizedBox(width: 72),
                  Expanded(flex: 2, child: _ProfileCard()),
                ]),
        ),
      ),
    );
  }
}

class _TextContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SectionHeader(
        tag: 'About',
        title: 'Professional\nSummary',
      ),
      const SizedBox(height: 28),
      Text(AppConstants.summary, style: tt.bodyLarge?.copyWith(height: 1.85))
          .animate().fadeIn(delay: 250.ms, duration: 700.ms),

      const SizedBox(height: 44),
      const SectionHeader(tag: 'Education', title: 'My Path'),
      const SizedBox(height: 24),
      _EduCard(
        icon: FontAwesomeIcons.school,
        title: 'STEM Ismailia School',
        sub: 'STEM High School  Science, Technology, Engineering & Mathematics',
        year: '2020 – 2023',
      ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.04),
      const SizedBox(height: 14),
      _EduCard(
        icon: FontAwesomeIcons.university,
        title: 'Faculty of Computer & Informatics',
        sub: 'B.Sc. Computer Science — Currently enrolled',
        year: '2023 – Present',
        highlight: true,
      ).animate().fadeIn(delay: 340.ms).slideX(begin: -0.04),
    ]);
  }
}

class _EduCard extends StatelessWidget {
  final IconData icon;
  final String title, sub, year;
  final bool highlight;
  const _EduCard({required this.icon, required this.title, required this.sub,
    required this.year, this.highlight = false});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: AppColors.bg2,
      border: Border.all(color: highlight ? AppColors.teal.withOpacity(0.4) : AppColors.border),
      borderRadius: BorderRadius.circular(12),
      boxShadow: highlight ? [BoxShadow(color: AppColors.tealGlow, blurRadius: 14)] : [],
    ),
    child: Row(children: [
      Container(width: 40, height: 40,
        decoration: BoxDecoration(
          color: AppColors.teal.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Center(child: FaIcon(icon, size: 16, color: AppColors.teal))),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontFamily:'Inter', fontSize:13,
          fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        const SizedBox(height: 3),
        Text(sub, style: const TextStyle(fontFamily:'Inter', fontSize:11,
          color: AppColors.textSecond)),
      ])),
      const SizedBox(width: 8),
      Text(year, style: const TextStyle(fontFamily:'Inter', fontSize:10,
        color: AppColors.textMuted)),
    ]),
  );
}

class _ProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(children: [
    // Avatar
    Container(
      width: 200, height: 200,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [AppColors.teal, AppColors.purple]),
        boxShadow: [
          BoxShadow(color: AppColors.teal.withOpacity(0.28), blurRadius: 40, offset: const Offset(0,8))],
      ),
      child: Container(
        margin: const EdgeInsets.all(3),
        decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.bg2),
        child: ClipOval(child: Image.asset(
          AppConstants.profileImage, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const Center(child: Text('HS', style: TextStyle(
            fontFamily:'SpaceGrotesk', fontSize:48, fontWeight:FontWeight.w800, color:AppColors.teal))),
        )),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 700.ms).scale(begin: const Offset(0.85, 0.85)),
    const SizedBox(height: 28),
    // Wrap(spacing: 12, runSpacing: 12, alignment: WrapAlignment.center,
    //   children: [
    //     _Stat('9+', 'Projects'),
    //     _Stat('2+', 'Years Coding'),
    //     _Stat('4', 'Team Projects'),
    //     _Stat('5', 'Solo App'),
    //   ],
    // ),
  ]);
}

class _Stat extends StatelessWidget {
  final String num, label;
  const _Stat(this.num, this.label);
  @override
  Widget build(BuildContext context) => Container(
    width: 96, height: 70,
    decoration: BoxDecoration(
      color: AppColors.bg2, border: Border.all(color: AppColors.border),
      borderRadius: BorderRadius.circular(12)),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(num, style: const TextStyle(fontFamily:'SpaceGrotesk', fontSize:22,
        fontWeight:FontWeight.w800, color:AppColors.teal)),
      Text(label, style: const TextStyle(fontFamily:'Inter', fontSize:10, color:AppColors.textSecond)),
    ]),
  ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.15);
}
