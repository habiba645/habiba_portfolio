// presentation/widgets/navbar.dart

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/providers/scroll_provider.dart';

class Navbar extends StatefulWidget {
  final ScrollController scrollController;
  const Navbar({super.key, required this.scrollController});
  @override State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  bool _scrolled = false;
  bool _mobileOpen = false;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final s = widget.scrollController.offset > 30;
    if (s != _scrolled) setState(() => _scrolled = s);
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      AnimatedContainer(
        duration: 300.ms,
        height: AppConstants.navbarHeight,
        decoration: BoxDecoration(
          color: AppColors.bg0.withOpacity(_scrolled ? 0.96 : 0.65),
          border: Border(bottom: BorderSide(
            color: _scrolled ? AppColors.border : Colors.transparent)),
          boxShadow: _scrolled
              ? [BoxShadow(color: AppColors.teal.withOpacity(0.04), blurRadius: 20, offset: const Offset(0,4))]
              : [],
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 44),
          child: isMobile ? _MobileBar() : _DesktopBar(),
        ),
      ),
      if (isMobile && _mobileOpen) _MobileMenu(onClose: () => setState(() => _mobileOpen = false)),
    ]).animate().fadeIn(duration: 500.ms);
  }

  Widget _DesktopBar() => Row(children: [
    _Logo(),
    const Spacer(),
    ...AppConstants.navItems.map((item) => _NavLink(label: item)),
    const SizedBox(width: 20),
    _CvBtn(),
  ]);

  Widget _MobileBar() => Row(children: [
    _Logo(),
    const Spacer(),
    IconButton(
      onPressed: () => setState(() => _mobileOpen = !_mobileOpen),
      icon: FaIcon(_mobileOpen ? FontAwesomeIcons.xmark : FontAwesomeIcons.bars,
        color: AppColors.textPrimary, size: 18),
    ),
  ]);
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    child: GestureDetector(
      onTap: () => scrollToSection(SectionKeys.hero),
      child: RichText(text: TextSpan(children: [
        const TextSpan(text: 'Habiba', style: TextStyle(
          fontFamily: 'SpaceGrotesk', fontSize: 18, fontWeight: FontWeight.w800,
          color: AppColors.textPrimary)),
        const TextSpan(text: '.dev', style: TextStyle(
          fontFamily: 'SpaceGrotesk', fontSize: 18, fontWeight: FontWeight.w800,
          color: AppColors.teal)),
      ])),
    ),
  );
}

class _NavLink extends StatefulWidget {
  final String label;
  const _NavLink({required this.label});
  @override State<_NavLink> createState() => _NavLinkState();
}
class _NavLinkState extends State<_NavLink> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: GestureDetector(
      onTap: () => scrollToSection(SectionKeys.keyFor(widget.label)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          AnimatedDefaultTextStyle(
            duration: 200.ms,
            style: TextStyle(fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w500,
              color: _hov ? AppColors.teal : AppColors.textSecond),
            child: Text(widget.label),
          ),
          AnimatedContainer(
            duration: 200.ms, height: 2,
            width: _hov ? 20 : 0,
            decoration: BoxDecoration(
              color: AppColors.teal, borderRadius: BorderRadius.circular(2)),
          ),
        ]),
      ),
    ),
  );
}

class _CvBtn extends StatefulWidget {
  @override State<_CvBtn> createState() => _CvBtnState();
}
class _CvBtnState extends State<_CvBtn> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: GestureDetector(
      onTap: () async {
        final uri = Uri.parse(AppConstants.cvUrl);
        if (await canLaunchUrl(uri)) launchUrl(uri);
      },
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: _hov ? AppColors.teal : Colors.transparent,
          border: Border.all(color: _hov ? AppColors.teal : AppColors.border),
          borderRadius: BorderRadius.circular(8),
          boxShadow: _hov ? [BoxShadow(color: AppColors.tealGlow, blurRadius: 14)] : [],
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          FaIcon(FontAwesomeIcons.download, size: 11,
            color: _hov ? AppColors.bg0 : AppColors.teal),
          const SizedBox(width: 7),
          Text('CV', style: TextStyle(fontFamily: 'Inter', fontSize: 13,
            fontWeight: FontWeight.w600,
            color: _hov ? AppColors.bg0 : AppColors.teal)),
        ]),
      ),
    ),
  );
}

class _MobileMenu extends StatelessWidget {
  final VoidCallback onClose;
  const _MobileMenu({required this.onClose});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    color: AppColors.bg1,
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      children: AppConstants.navItems.map((item) => ListTile(
        dense: true,
        title: Text(item, style: const TextStyle(fontFamily:'Inter', fontSize:14, color:AppColors.textPrimary)),
        trailing: const FaIcon(FontAwesomeIcons.chevronRight, size:11, color:AppColors.textMuted),
        onTap: () {
          onClose();
          Future.delayed(200.ms, () => scrollToSection(SectionKeys.keyFor(item)));
        },
      )).toList(),
    ),
  ).animate().fadeIn(duration: 200.ms).slideY(begin: -0.1);
}
