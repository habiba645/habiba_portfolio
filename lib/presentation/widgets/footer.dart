// presentation/widgets/footer.dart

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/providers/scroll_provider.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 44, vertical: 28),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
        color: AppColors.bg1,
      ),
      child: isMobile ? _MobileFooter() : _DesktopFooter(),
    );
  }
}

class _DesktopFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Row(children: [
    _Logo(),
    const Spacer(),
    Text('© ${DateTime.now().year} Habiba Salah · Built with Flutter 💙',
      style: const TextStyle(fontFamily:'Inter', fontSize:12, color:AppColors.textMuted)),
    const Spacer(),
    _FIcon(FontAwesomeIcons.github,   AppConstants.githubUrl,   AppColors.textPrimary),
    const SizedBox(width:16),
    _FIcon(FontAwesomeIcons.linkedin, AppConstants.linkedinUrl, const Color(0xFF0A66C2)),
    const SizedBox(width:16),
    _FIcon(FontAwesomeIcons.envelope, 'mailto:${AppConstants.email}', AppColors.teal),
    const SizedBox(width:16),
    _FIcon(FontAwesomeIcons.whatsapp,
      'https://wa.me/${AppConstants.whatsapp.replaceAll('+','')}',
      const Color(0xFF25D366)),
  ]);
}

class _MobileFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Column(children:[
    _Logo(),
    const SizedBox(height:16),
    Row(mainAxisAlignment:MainAxisAlignment.center, children:[
      _FIcon(FontAwesomeIcons.github,   AppConstants.githubUrl,   AppColors.textPrimary),
      const SizedBox(width:20),
      _FIcon(FontAwesomeIcons.linkedin, AppConstants.linkedinUrl, const Color(0xFF0A66C2)),
      const SizedBox(width:20),
      _FIcon(FontAwesomeIcons.envelope, 'mailto:${AppConstants.email}', AppColors.teal),
      const SizedBox(width:20),
      _FIcon(FontAwesomeIcons.whatsapp,
        'https://wa.me/${AppConstants.whatsapp.replaceAll('+','')}',
        const Color(0xFF25D366)),
    ]),
    const SizedBox(height:14),
    Text('© ${DateTime.now().year} · Built with Flutter 💙',
      style:const TextStyle(fontFamily:'Inter', fontSize:11, color:AppColors.textMuted)),
  ]);
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => scrollToSection(SectionKeys.hero),
    child: const MouseRegion(cursor: SystemMouseCursors.click,
      child: Text('Habiba.dev', style: TextStyle(fontFamily:'SpaceGrotesk',
        fontSize:14, fontWeight:FontWeight.w700, color:AppColors.teal))),
  );
}

class _FIcon extends StatefulWidget {
  final IconData icon; final String url; final Color hover;
  const _FIcon(this.icon, this.url, this.hover);
  @override State<_FIcon> createState() => _FIconState();
}
class _FIconState extends State<_FIcon> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: GestureDetector(
      onTap: () async {
        final u = Uri.parse(widget.url);
        if (await canLaunchUrl(u)) launchUrl(u);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds:180),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _hov ? widget.hover.withOpacity(0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(8)),
        child: FaIcon(widget.icon, size:16,
          color: _hov ? widget.hover : AppColors.textMuted),
      ),
    ),
  );
}
