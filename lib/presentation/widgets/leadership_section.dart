// presentation/widgets/leadership_section.dart
// Leadership & Activities section — STEM, entrepreneurship, Enactus

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/providers/scroll_provider.dart';
import 'section_header.dart';

class _Activity {
  final IconData icon;
  final String title, desc;
  final Color color;
  const _Activity(this.icon, this.title, this.desc, this.color);
}

const _activities = [
  _Activity(
    FontAwesomeIcons.seedling,
    'Enactus',
    'Member of Enactus — a global student entrepreneurship organisation. '
    'Working on projects where technology creates measurable social and '
    'economic impact in local communities.',
    AppColors.teal,
  ),
  _Activity(
    FontAwesomeIcons.flask,
    'STEM Education',
    'Graduate of STEM Ismailia School. Strong belief that rigorous '
    'science and engineering education is the most valuable foundation '
    'for building anything that actually works.',
    AppColors.purpleLight,
  ),
  _Activity(
    FontAwesomeIcons.lightbulb,
    'Entrepreneurship',
    'Interested in how technology drives real-world impact. '
    'Passionate about building products from scratch, from idea to shipped — '
    'not just writing code but solving actual problems.',
    AppColors.teal,
  ),
  _Activity(
    FontAwesomeIcons.peopleGroup,
    'Student Leadership',
    'Active contributor in university student activities. Collaborative '
    'mindset developed through cross-functional team projects, PR reviews, '
    'and architecture discussions in team settings.',
    AppColors.purpleLight,
  ),
];

class LeadershipSection extends StatelessWidget {
  const LeadershipSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      key: SectionKeys.leadership,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 60, vertical: 100),
      decoration: BoxDecoration(color: AppColors.bg1.withOpacity(0.4)),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SectionHeader(
              tag: 'Leadership',
              title: 'Beyond the Code',
              subtitle:
                  'Outside coding, I care about how technology drives '
                  'real-world impact through entrepreneurship and STEM initiatives.',
            ),
            const SizedBox(height: 52),
            _ActivityGrid(isMobile: isMobile),
            const SizedBox(height: 48),
            // _QuoteCard(),
          ]),
        ),
      ),
    );
  }
}

class _ActivityGrid extends StatelessWidget {
  final bool isMobile;
  const _ActivityGrid({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final cols = isMobile ? 1 : 2;
    final spacing = 20.0;
    final availW = context.screenWidth - (isMobile ? 48 : 120);
    final itemW = (availW - (cols - 1) * spacing) / cols;

    return Wrap(
      spacing: spacing, runSpacing: spacing,
      children: _activities.asMap().entries.map((e) =>
        SizedBox(
          width: itemW.clamp(280, 600),
          child: _ActivityCard(a: e.value, delay: (e.key * 80).ms),
        ),
      ).toList(),
    );
  }
}

class _ActivityCard extends StatefulWidget {
  final _Activity a;
  final Duration delay;
  const _ActivityCard({required this.a, required this.delay});
  @override State<_ActivityCard> createState() => _ActivityCardState();
}
class _ActivityCardState extends State<_ActivityCard> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: AnimatedContainer(
      duration: 250.ms,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: _hov ? AppColors.bg3 : AppColors.bg2,
        border: Border.all(
          color: _hov ? widget.a.color.withOpacity(0.5) : AppColors.border),
        borderRadius: BorderRadius.circular(16),
        boxShadow: _hov
            ? [BoxShadow(color: widget.a.color.withOpacity(0.13), blurRadius: 22)]
            : [],
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        AnimatedContainer(
          duration: 250.ms, width: 44, height: 44,
          decoration: BoxDecoration(
            color: widget.a.color.withOpacity(_hov ? 0.18 : 0.1),
            borderRadius: BorderRadius.circular(12)),
          child: Center(child: FaIcon(widget.a.icon, size: 18, color: widget.a.color)),
        ),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.a.title, style: const TextStyle(fontFamily:'Inter',
            fontSize:14, fontWeight:FontWeight.w600, color:AppColors.textPrimary)),
          const SizedBox(height: 7),
          Text(widget.a.desc, style: const TextStyle(fontFamily:'Inter',
            fontSize:13, color:AppColors.textSecond, height:1.65)),
        ])),
      ]),
    ).animate().fadeIn(delay: widget.delay, duration: 500.ms).slideY(begin: 0.08),
  );
}

// class _QuoteCard extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) => Container(
//     width: double.infinity,
//     padding: const EdgeInsets.all(28),
//     decoration: BoxDecoration(
//       gradient: LinearGradient(
//         begin: Alignment.topLeft, end: Alignment.bottomRight,
//         colors: [AppColors.teal.withOpacity(0.06), AppColors.purple.withOpacity(0.06)]),
//       border: Border.all(color: AppColors.teal.withOpacity(0.2)),
//       borderRadius: BorderRadius.circular(16),
//     ),
//     child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//       const FaIcon(FontAwesomeIcons.quoteLeft, size: 20, color: AppColors.teal),
//       const SizedBox(height: 14),
//       const Text(
//         'Technology is most meaningful when it solves a problem someone '
//         'actually has not when it looks impressive in a demo.',
//         style: TextStyle(fontFamily:'Inter', fontSize:15, color:AppColors.textPrimary,
//           height:1.7, fontStyle:FontStyle.italic),
//       ),
//       const SizedBox(height: 12),
//       const Text('— Habiba Salah', style: TextStyle(fontFamily:'Inter',
//         fontSize:12, color:AppColors.teal, fontWeight:FontWeight.w600)),
//     ]),
//   ).animate().fadeIn(delay: 400.ms, duration: 600.ms);
// }
