// presentation/widgets/skills_section.dart
// Glowing icon grid matching spec categories with hover-reveal descriptions

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:habiba_portfolio/core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/providers/scroll_provider.dart';
import 'section_header.dart';

class _Skill {
  final IconData icon;
  final String name, desc;
  final Color color;
  const _Skill(this.icon, this.name, this.desc, this.color);
}

// ── Category model ────────────────────────────────────────────────
class _Category {
  final String label;
  final List<_Skill> skills;
  const _Category(this.label, this.skills);
}

const _categories = <_Category>[
  _Category('Mobile Development', [
    _Skill(FontAwesomeIcons.mobile, 'Flutter',
      'Widgets & UI · Animations · State (Cubit/Bloc/Provider) · '
      'Networking · SQLite · SharedPrefs · Firebase · Animations',
      Color(0xFF54C5F8)),
    _Skill(FontAwesomeIcons.code, 'Dart',
      'Async/await · Streams · Null safety · OOP & functional patterns',
      Color(0xFF00B4AB)),
  ]),
  _Category('Frontend', [
    _Skill(FontAwesomeIcons.html5,   'HTML',       'Semantic markup · accessibility ', Color(0xFFE34F26)),
    _Skill(FontAwesomeIcons.css3Alt, 'CSS',         'Flexbox · Grid · animations · responsive design', Color(0xFF1572B6)),
    _Skill(FontAwesomeIcons.js,      'JavaScript', 'java script ', Color(0xFFF7DF1E)),
    _Skill(FontAwesomeIcons.bootstrap, 'Bootstrap', 'Responsive grid · components · utilities', Color(0xFF7952B3)),
    _Skill(FontAwesomeIcons.flutter, 'flutter web', 'Responsive layouts · state management · API integration', Color(0xFF54C5F8))
  ]),
  _Category('Backend / APIs and ML', [
    _Skill(FontAwesomeIcons.server,   '.Net',    'RESTful endpoints · Entity Framework · async routes', Color(0xFF009688)),
    _Skill(FontAwesomeIcons.database, 'SQL',         'Schema design · joins · stored procedures', Color(0xFF336791)),
    _Skill(FontAwesomeIcons.arrowsLeftRight, 'REST APIs', 'HTTP methods · JSON · auth patterns', Color(0xFF00FFD1)),
    _Skill(FontAwesomeIcons.python, 'Python', 'On-device ML (TFLite) · Machine learning basics', Color(0xFF54C5F8)),
  ]),
  _Category('Tools', [
      _Skill(FontAwesomeIcons.codeCommit, 'Visual Studio Code', 'Extensions · debugging · Git integration', Color(0xFF5C2D91)),
    _Skill(FontAwesomeIcons.codeBranch, 'Git / GitHub', 'Branching · PRs · code review · CI basics', Color(0xFFF05032)),
    _Skill(FontAwesomeIcons.vial,       'Postman',      'API testing · collections · environments', Color(0xFFFF6C37)),
    _Skill(FontAwesomeIcons.fire,       'Firebase',     'FCM notifications · Auth · Firestore basics', Color(0xFFFFCA28)),
    _Skill(FontAwesomeIcons.listCheck,  'ClickUp',      'Project management · sprint tracking', Color(0xFF7B68EE)),
  ]),
  _Category('Personal Skills', [
    _Skill(FontAwesomeIcons.peopleGroup,  'Collaboration',      'Team player, async & sync communication', Color(0xFF00FFD1)),
    _Skill(FontAwesomeIcons.codePullRequest, 'PR Reviews',      'Code review, constructive feedback loops', Color(0xFFA78BFA)),
    _Skill(FontAwesomeIcons.sitemap,      'Architecture',       'Clean arch, SOLID, layered design patterns', Color(0xFF54C5F8)),
    _Skill(FontAwesomeIcons.puzzlePiece,       'Problem Solving',    'Breaking down complexity into clear steps', Color(0xFFF7DF1E)),
    _Skill(FontAwesomeIcons.accusoft, "presentation", "Effective communication and public speaking skills", Color(0xFF00FFD1))
  ]),
];

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      key: SectionKeys.skills,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 60, vertical: 100),
      decoration: BoxDecoration(color: AppColors.bg1.withOpacity(0.4)),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SectionHeader(
              tag: 'Skills',
              title: 'My Toolkit',
              subtitle: 'Technologies I build with. Hover to learn more.',
            ),
            const SizedBox(height: 52),
            ..._categories.map((cat) => _CategoryBlock(cat: cat, isMobile: isMobile)),
          ]),
        ),
      ),
    );
  }
}

class _CategoryBlock extends StatelessWidget {
  final _Category cat;
  final bool isMobile;
  const _CategoryBlock({required this.cat, required this.isMobile});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(cat.label, style: const TextStyle(
        fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600,
        color: AppColors.textMuted, letterSpacing: 1.4)),
      const SizedBox(height: 16),
      Wrap(
        spacing: 12, runSpacing: 12,
        children: cat.skills.map((s) => _SkillCard(skill: s)).toList(),
      ),
      const SizedBox(height: 40),
    ],
  );
}

class _SkillCard extends StatefulWidget {
  final _Skill skill;
  const _SkillCard({required this.skill});
  @override State<_SkillCard> createState() => _SkillCardState();
}
class _SkillCardState extends State<_SkillCard> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    final w = isMobile
        ? (MediaQuery.of(context).size.width - 48 - 12) / 2
        : 200.0;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hov = true),
      onExit:  (_) => setState(() => _hov = false),
      child: AnimatedContainer(
        duration: 250.ms,
        width: w,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _hov ? AppColors.bg3 : AppColors.bg2,
          border: Border.all(
            color: _hov ? widget.skill.color.withOpacity(0.6) : AppColors.border,
            width: _hov ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: _hov
              ? [BoxShadow(color: widget.skill.color.withOpacity(0.22), blurRadius: 22)]
              : [],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            AnimatedContainer(
              duration: 250.ms,
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: widget.skill.color.withOpacity(_hov ? 0.18 : 0.08),
                borderRadius: BorderRadius.circular(9),
                boxShadow: _hov
                    ? [BoxShadow(color: widget.skill.color.withOpacity(0.3), blurRadius: 12)]
                    : [],
              ),
              child: Center(child: FaIcon(widget.skill.icon, size: 15,
                color: _hov ? widget.skill.color : AppColors.textSecond)),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(widget.skill.name, style: const TextStyle(
              fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600,
              color: AppColors.textPrimary))),
          ]),
          AnimatedCrossFade(
            duration: 250.ms,
            crossFadeState: _hov ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(widget.skill.desc, style: TextStyle(
                fontFamily: 'Inter', fontSize: 11,
                color: AppColors.textSecond.withOpacity(0.9), height: 1.6)),
            ),
          ),
        ]),
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1);
  }
}

// make maxContentWidth accessible here
extension _Ext on AppConstants {
  static double get maxW => AppConstants.maxContentWidth;
}
