// presentation/widgets/hero_section.dart
// Full-screen hero with animated particles, typewriter roles, tech icon grid

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/providers/scroll_provider.dart';
import 'particle_background.dart';

// Tech icon data shown in the glowing grid
class _TechItem {
  final IconData icon;
  final String label;
  final Color color;
  const _TechItem(this.icon, this.label, this.color);
}

const _techItems = [
  _TechItem(FontAwesomeIcons.flutter,      'Flutter',     Color(0xFF54C5F8)),
  _TechItem(FontAwesomeIcons.code,         'Dart',        Color(0xFF00B4AB)),
  _TechItem(FontAwesomeIcons.java,         'java',        Color.fromARGB(255, 53, 135, 18)),
  _TechItem(FontAwesomeIcons.python,       'Python',      Color(0xFF3776AB)),
  _TechItem(FontAwesomeIcons.js,           'JavaScript',  Color(0xFFF7DF1E)),
  _TechItem(FontAwesomeIcons.html5,        'HTML',        Color(0xFFE34F26)),
  _TechItem(FontAwesomeIcons.css3Alt,      'CSS',         Color(0xFF1572B6)),
  _TechItem(FontAwesomeIcons.codeBranch,   'Git',         Color(0xFFF05032)),
  _TechItem(FontAwesomeIcons.database,     'SQL',       Color(0xFF4479A1)),
  
];

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});
  @override State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _roleCtrl;
  int _roleIndex = 0;
  final _roles = [AppConstants.role1, AppConstants.role2];

  @override
  void initState() {
    super.initState();
    _roleCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 3))
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed) {
          Future.delayed(1200.ms, () {
            if (mounted) setState(() => _roleIndex = (_roleIndex + 1) % _roles.length);
            _roleCtrl.forward(from: 0);
          });
        }
      })
      ..forward();
  }

  @override void dispose() { _roleCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return SizedBox(
      height: context.screenHeight,
      child: Stack(children: [
        // Animated particles
        const Positioned.fill(child: ParticleBackground()),

        // Radial glow
        Positioned.fill(child: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(center: Alignment.center, radius: 0.9, colors: [
              AppColors.teal.withOpacity(0.04),
              AppColors.purple.withOpacity(0.03),
              Colors.transparent,
            ]),
          ),
        )),

        // Main content
        Center(child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 40),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 80),

                  // Available badge
                  _AvailableBadge()
                      .animate().fadeIn(delay: 200.ms, duration: 500.ms),
                  const SizedBox(height: 24),

                  // Name
                  Text(AppConstants.name,
                    textAlign: TextAlign.center,
                    style: context.tt.displayLarge?.copyWith(
                      fontSize: isMobile ? 44 : 72),
                  ).animate().fadeIn(delay: 350.ms, duration: 700.ms)
                      .slideY(begin: 0.25, curve: Curves.easeOutCubic),

                  const SizedBox(height: 14),

                  // Animated role (cycles through 3 roles)
                  AnimatedSwitcher(
                    duration: 400.ms,
                    transitionBuilder: (child, anim) => FadeTransition(
                      opacity: anim,
                      child: SlideTransition(
                        position: Tween(begin: const Offset(0, 0.3), end: Offset.zero)
                            .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
                        child: child,
                      ),
                    ),
                    child: ShaderMask(
                      key: ValueKey(_roleIndex),
                      shaderCallback: (b) => const LinearGradient(
                        colors: [AppColors.teal, AppColors.purpleLight],
                      ).createShader(b),
                      child: Text(_roles[_roleIndex],
                        textAlign: TextAlign.center,
                        style: context.tt.displaySmall?.copyWith(
                          fontSize: isMobile ? 18 : 26,
                          color: Colors.white, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Tagline
                  Text(AppConstants.tagline,
                    textAlign: TextAlign.center,
                    style: context.tt.bodyLarge?.copyWith(
                      color: AppColors.textSecond, fontSize: isMobile ? 14 : 16),
                  ).animate().fadeIn(delay: 600.ms, duration: 600.ms),

                  const SizedBox(height: 6),

                  // Humor line
                  Text('"${AppConstants.humor}"',
                    textAlign: TextAlign.center,
                    style: context.tt.bodyMedium?.copyWith(
                      color: AppColors.tealDim,
                      fontStyle: FontStyle.italic,
                      fontSize: isMobile ? 12 : 14),
                  ).animate().fadeIn(delay: 750.ms, duration: 600.ms),

                  const SizedBox(height: 36),

                  // CTAs
                  Wrap(
                    spacing: 14, runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: [
                      _PrimaryBtn(label: 'View Projects',
                        icon: FontAwesomeIcons.arrowDown,
                        onTap: () => scrollToSection(SectionKeys.projects)),
                      _OutlineBtn(label: 'Download CV',
                        icon: FontAwesomeIcons.download,
                        onTap: () async {
                          final u = Uri.parse(AppConstants.cvUrl);
                          if (await canLaunchUrl(u)) launchUrl(u);
                        }),
                    ],
                  ).animate().fadeIn(delay: 900.ms, duration: 600.ms).slideY(begin: 0.15),

                  const SizedBox(height: 56),

                  // Tech icons grid
                  _TechGrid(isMobile: isMobile)
                      .animate().fadeIn(delay: 1000.ms, duration: 700.ms),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        )),
      ]),
    );
  }
}

// ── Glowing tech icon grid ────────────────────────────────────────────────────
class _TechGrid extends StatelessWidget {
  final bool isMobile;
  const _TechGrid({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final cols = isMobile ? 4 : 6;
    return Wrap(
      spacing: 12, runSpacing: 12,
      alignment: WrapAlignment.center,
      children: _techItems.map((t) => _TechIcon(item: t)).toList(),
    );
  }
}

class _TechIcon extends StatefulWidget {
  final _TechItem item;
  const _TechIcon({required this.item});
  @override State<_TechIcon> createState() => _TechIconState();
}
class _TechIconState extends State<_TechIcon> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: AnimatedContainer(
      duration: 220.ms,
      width: 64, height: 64,
      decoration: BoxDecoration(
        color: _hov ? widget.item.color.withOpacity(0.12) : AppColors.bg2,
        border: Border.all(
          color: _hov ? widget.item.color.withOpacity(0.7) : AppColors.border,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: _hov
            ? [BoxShadow(color: widget.item.color.withOpacity(0.35), blurRadius: 18)]
            : [],
      ),
      child: Tooltip(
        message: widget.item.label,
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          FaIcon(widget.item.icon, size: 20,
            color: _hov ? widget.item.color : AppColors.textSecond),
          const SizedBox(height: 4),
          Text(widget.item.label, style: TextStyle(
            fontFamily: 'Inter', fontSize: 8, fontWeight: FontWeight.w500,
            color: _hov ? widget.item.color : AppColors.textMuted,
          )),
        ]),
      ),
    ),
  );
}

// ── Available badge ───────────────────────────────────────────────────────────
class _AvailableBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(
      color: AppColors.teal.withOpacity(0.08),
      border: Border.all(color: AppColors.teal.withOpacity(0.3)),
      borderRadius: BorderRadius.circular(50),
    ),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 6, height: 6,
        decoration: const BoxDecoration(color: AppColors.teal, shape: BoxShape.circle))
          .animate(onPlay: (c) => c.repeat()).fadeOut(duration: 900.ms).then().fadeIn(duration: 900.ms),
      const SizedBox(width: 8),
      const Text('Available for opportunities', style: TextStyle(
        fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w500,
        color: AppColors.teal, letterSpacing: 0.2,
      )),
    ]),
  );
}

// ── Buttons ───────────────────────────────────────────────────────────────────
class _PrimaryBtn extends StatefulWidget {
  final String label; final IconData icon; final VoidCallback onTap;
  const _PrimaryBtn({required this.label, required this.icon, required this.onTap});
  @override State<_PrimaryBtn> createState() => _PrimaryBtnState();
}
class _PrimaryBtnState extends State<_PrimaryBtn> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: GestureDetector(
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 13),
        decoration: BoxDecoration(
          color: _hov ? AppColors.tealDim : AppColors.teal,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(
            color: AppColors.teal.withOpacity(_hov ? 0.45 : 0.22),
            blurRadius: _hov ? 28 : 14, offset: const Offset(0,4))],
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          FaIcon(widget.icon, size: 13, color: AppColors.bg0),
          const SizedBox(width: 10),
          Text(widget.label, style: const TextStyle(
            fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.bg0)),
        ]),
      ),
    ),
  );
}

class _OutlineBtn extends StatefulWidget {
  final String label; final IconData icon; final VoidCallback onTap;
  const _OutlineBtn({required this.label, required this.icon, required this.onTap});
  @override State<_OutlineBtn> createState() => _OutlineBtnState();
}
class _OutlineBtnState extends State<_OutlineBtn> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: GestureDetector(
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 13),
        decoration: BoxDecoration(
          color: _hov ? AppColors.border : Colors.transparent,
          border: Border.all(color: _hov ? AppColors.borderHover : AppColors.border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          FaIcon(widget.icon, size: 13, color: AppColors.textPrimary),
          const SizedBox(width: 10),
          Text(widget.label, style: const TextStyle(
            fontFamily: 'Inter', fontSize: 14, fontWeight: FontWeight.w600,
            color: AppColors.textPrimary)),
        ]),
      ),
    ),
  );
}
