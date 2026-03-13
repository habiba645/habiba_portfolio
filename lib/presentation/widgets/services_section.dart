// presentation/widgets/services_section.dart
// What I offer — 6 service cards with icons, description, hover glow

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/providers/scroll_provider.dart';
import 'section_header.dart';

class _Service {
  final IconData icon;
  final String title, desc;
  final Color accent;
  const _Service(this.icon, this.title, this.desc, this.accent);
}

const _services = [
  _Service(FontAwesomeIcons.mobile, 'Flutter  mobile App Development',
    'Cross-platform mobile apps with smooth animations, clean architecture, '
    ,
    AppColors.teal),
  _Service(FontAwesomeIcons.globe, 'Flutter Web',
    'Responsive Flutter Web frontends with performant rendering, SEO-friendly '
    'structure, and pixel-perfect layouts across all screen sizes.',
    AppColors.purpleLight),
  _Service(FontAwesomeIcons.robot, 'AI Integration',
    'Embedding on-device ML models (TFLite) or connecting cloud AI APIs into '
    'Flutter and web apps — making your product actually smart.',
    AppColors.teal),
  // _Service(FontAwesomeIcons.server, 'Backend & APIs',
  //   'RESTful API development with FastAPI or .Net. Database design, session '
  //   'handling, and clean backend logic that plays well with any frontend.',
  //   AppColors.purpleLight),
  
  _Service(FontAwesomeIcons.cartShopping, 'Full-Stack Web Products',
    'End-to-end web applications: product catalogues, e-commerce flows, '
    'seller dashboards, order management — everything included.',
    AppColors.purpleLight),
];

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      key: SectionKeys.services,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 60, vertical: 100),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SectionHeader(
              tag: 'Services',
              title: 'What I Build',
              // subtitle: 'From first commit to production deployment.',
            ),
            const SizedBox(height: 52),
            _ServicesGrid(isMobile: isMobile),
          ]),
        ),
      ),
    );
  }
}

class _ServicesGrid extends StatelessWidget {
  final bool isMobile;
  const _ServicesGrid({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final cols = isMobile ? 1 : (context.isTablet ? 2 : 3);
    final spacing = 20.0;
    final totalH = isMobile ? 48.0 : 120.0;
    final itemW = (context.screenWidth - totalH - (cols - 1) * spacing) / cols;

    return Wrap(
      spacing: spacing, runSpacing: spacing,
      children: _services.asMap().entries.map((e) =>
        SizedBox(
          width: itemW.clamp(260, 420),
          child: _ServiceCard(s: e.value, delay: (e.key * 80).ms),
        ),
      ).toList(),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final _Service s;
  final Duration delay;
  const _ServiceCard({required this.s, required this.delay});
  @override State<_ServiceCard> createState() => _ServiceCardState();
}
class _ServiceCardState extends State<_ServiceCard> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: AnimatedContainer(
      duration: 250.ms,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _hov ? AppColors.bg3 : AppColors.bg2,
        border: Border.all(
          color: _hov ? widget.s.accent.withOpacity(0.5) : AppColors.border),
        borderRadius: BorderRadius.circular(16),
        boxShadow: _hov
            ? [BoxShadow(color: widget.s.accent.withOpacity(0.14), blurRadius: 24)]
            : [],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        AnimatedContainer(
          duration: 250.ms, width: 46, height: 46,
          decoration: BoxDecoration(
            color: widget.s.accent.withOpacity(_hov ? 0.18 : 0.1),
            borderRadius: BorderRadius.circular(12)),
          child: Center(child: FaIcon(widget.s.icon, size: 19, color: widget.s.accent)),
        ),
        const SizedBox(height: 16),
        Text(widget.s.title, style: const TextStyle(fontFamily: 'Inter',
          fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        const SizedBox(height: 10),
        Text(widget.s.desc, style: const TextStyle(fontFamily: 'Inter',
          fontSize: 13, color: AppColors.textSecond, height: 1.65)),
      ]),
    ).animate().fadeIn(delay: widget.delay, duration: 500.ms).slideY(begin: 0.08),
  );
}
