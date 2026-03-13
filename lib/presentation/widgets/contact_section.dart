// presentation/widgets/contact_section.dart

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/providers/scroll_provider.dart';
import 'section_header.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      key: SectionKeys.contact,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 60, vertical: 100),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SectionHeader(
              tag: 'Contact',
              title: "Let's Build\nSomething.",
              subtitle: 'Open to freelance projects, full-time and part-time roles, and interesting problems.',
            ),
            const SizedBox(height: 56),
            isMobile
                ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    _ContactForm(), const SizedBox(height: 40), _Links()])
                : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(flex: 3, child: _ContactForm()),
                    const SizedBox(width: 60),
                    Expanded(flex: 2, child: _Links()),
                  ]),
          ]),
        ),
      ),
    );
  }
}

// ── Form ─────────────────────────────────────────────────────────
class _ContactForm extends StatefulWidget {
  @override State<_ContactForm> createState() => _ContactFormState();
}
class _ContactFormState extends State<_ContactForm> {
  final _name    = TextEditingController();
  final _email   = TextEditingController();
  final _message = TextEditingController();
  bool _sent = false, _loading = false;

  @override void dispose() {
    _name.dispose(); _email.dispose(); _message.dispose(); super.dispose();
  }

  Future<void> _submit() async {
    if (_name.text.isEmpty || _email.text.isEmpty || _message.text.isEmpty) return;
    setState(() => _loading = true);
    final sub  = Uri.encodeComponent('Portfolio Contact from ${_name.text}');
    final body = Uri.encodeComponent('Name: ${_name.text}\nEmail: ${_email.text}\n\n${_message.text}');
    final uri  = Uri.parse('mailto:${AppConstants.email}?subject=$sub&body=$body');
    await Future.delayed(600.ms);
    if (await canLaunchUrl(uri)) launchUrl(uri);
    setState(() { _loading = false; _sent = true; });
  }

  @override
  Widget build(BuildContext context) {
    if (_sent) return _ThankYou();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _Field(label:'Name', ctrl:_name, hint:'Your name'),
      const SizedBox(height:16),
      _Field(label:'Email', ctrl:_email, hint:'your@email.com'),
      const SizedBox(height:16),
      _Field(label:'Message', ctrl:_message, hint:'Tell me about your project...', lines:5),
      const SizedBox(height:24),
      _SendBtn(loading:_loading, onTap:_submit),
    ]).animate().fadeIn(duration:600.ms).slideY(begin:0.05);
  }
}

class _Field extends StatelessWidget {
  final String label, hint;
  final TextEditingController ctrl;
  final int lines;
  const _Field({required this.label, required this.ctrl, required this.hint, this.lines = 1});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontFamily:'Inter', fontSize:12,
        fontWeight:FontWeight.w600, color:AppColors.textSecond)),
      const SizedBox(height:8),
      TextField(
        controller: ctrl, maxLines: lines,
        style: const TextStyle(fontFamily:'Inter', fontSize:14, color:AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color:AppColors.textMuted, fontSize:13),
          filled: true, fillColor: AppColors.bg2,
          border: OutlineInputBorder(
            borderRadius:BorderRadius.circular(10),
            borderSide:const BorderSide(color:AppColors.border)),
          enabledBorder: OutlineInputBorder(
            borderRadius:BorderRadius.circular(10),
            borderSide:const BorderSide(color:AppColors.border)),
          focusedBorder: OutlineInputBorder(
            borderRadius:BorderRadius.circular(10),
            borderSide:const BorderSide(color:AppColors.teal, width:1.5)),
          contentPadding:const EdgeInsets.symmetric(horizontal:16, vertical:14),
        ),
      ),
    ],
  );
}

class _SendBtn extends StatefulWidget {
  final bool loading; final VoidCallback onTap;
  const _SendBtn({required this.loading, required this.onTap});
  @override State<_SendBtn> createState() => _SendBtnState();
}
class _SendBtnState extends State<_SendBtn> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: GestureDetector(
      onTap: widget.loading ? null : widget.onTap,
      child: AnimatedContainer(
        duration: 200.ms, width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical:14),
        decoration: BoxDecoration(
          color: _hov ? AppColors.tealDim : AppColors.teal,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(
            color:AppColors.teal.withOpacity(_hov?0.4:0.2),
            blurRadius:_hov?24:12)]),
        child: Center(child: widget.loading
          ? const SizedBox(width:18, height:18,
              child:CircularProgressIndicator(strokeWidth:2, color:AppColors.bg0))
          : const Row(mainAxisSize:MainAxisSize.min, children:[
              FaIcon(FontAwesomeIcons.paperPlane, size:13, color:AppColors.bg0),
              SizedBox(width:10),
              Text('Send Message', style:TextStyle(fontFamily:'Inter',
                fontSize:14, fontWeight:FontWeight.w700, color:AppColors.bg0)),
            ])),
      ),
    ),
  );
}

class _ThankYou extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(32),
    decoration: BoxDecoration(
      color: AppColors.teal.withOpacity(0.07),
      border: Border.all(color: AppColors.teal.withOpacity(0.3)),
      borderRadius: BorderRadius.circular(16)),
    child: Column(children:[
      const FaIcon(FontAwesomeIcons.circleCheck, size:38, color:AppColors.teal),
      const SizedBox(height:16),
      const Text("Message sent! ✨", style:TextStyle(fontFamily:'SpaceGrotesk',
        fontSize:20, fontWeight:FontWeight.w700, color:AppColors.textPrimary)),
      const SizedBox(height:8),
      const Text("I'll get back to you as soon as possible.", style:TextStyle(
        fontFamily:'Inter', fontSize:14, color:AppColors.textSecond)),
    ]),
  ).animate().fadeIn(duration:500.ms).scale(begin:const Offset(0.9,0.9));
}

// ── Social links ────────────────────────────────────────────────
class _Links extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final links = [
      _L(FontAwesomeIcons.github,   'GitHub',
        AppConstants.githubUrl,   AppColors.textPrimary),
      _L(FontAwesomeIcons.linkedin, 'LinkedIn',
        AppConstants.linkedinUrl, const Color(0xFF0A66C2)),
      _L(FontAwesomeIcons.envelope, 'Email',
        'mailto:${AppConstants.email}', AppColors.teal),
      _L(FontAwesomeIcons.whatsapp, 'WhatsApp',
        'https://wa.me/${AppConstants.whatsapp.replaceAll('+','')}',
        const Color(0xFF25D366)),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Reach out', style: TextStyle(fontFamily:'SpaceGrotesk',
        fontSize:18, fontWeight:FontWeight.w600, color:AppColors.textPrimary)),
      const SizedBox(height:20),
      ...links.asMap().entries.map((e) => Padding(
        padding: const EdgeInsets.only(bottom:12),
        child: _LinkTile(l:e.value)
            .animate().fadeIn(delay:(e.key*80).ms, duration:400.ms).slideX(begin:0.08),
      )),
      const SizedBox(height:24),
      _AvailCard(),
    ]);
  }
}

class _L {
  final IconData icon; final String label, url; final Color color;
  const _L(this.icon, this.label, this.url, this.color);
}

class _LinkTile extends StatefulWidget {
  final _L l;
  const _LinkTile({required this.l});
  @override State<_LinkTile> createState() => _LinkTileState();
}
class _LinkTileState extends State<_LinkTile> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: GestureDetector(
      onTap: () async {
        final u = Uri.parse(widget.l.url);
        if (await canLaunchUrl(u)) launchUrl(u);
      },
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal:16, vertical:12),
        decoration: BoxDecoration(
          color: _hov ? AppColors.bg3 : AppColors.bg2,
          border: Border.all(
            color: _hov ? widget.l.color.withOpacity(0.45) : AppColors.border),
          borderRadius: BorderRadius.circular(12)),
        child: Row(children:[
          FaIcon(widget.l.icon, size:16, color:widget.l.color),
          const SizedBox(width:14),
          Text(widget.l.label, style:TextStyle(fontFamily:'Inter', fontSize:14,
            fontWeight:FontWeight.w500,
            color: _hov ? AppColors.textPrimary : AppColors.textSecond)),
          const Spacer(),
          FaIcon(FontAwesomeIcons.arrowUpRightFromSquare, size:11,
            color: _hov ? widget.l.color : AppColors.textMuted),
        ]),
      ),
    ),
  );
}

class _AvailCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: AppColors.teal.withOpacity(0.07),
      border: Border.all(color: AppColors.teal.withOpacity(0.25)),
      borderRadius: BorderRadius.circular(14)),
    child: Row(children:[
      Container(width:8, height:8,
        decoration:const BoxDecoration(color:AppColors.teal, shape:BoxShape.circle))
          .animate(onPlay:(c)=>c.repeat())
          .fadeOut(duration:900.ms).then().fadeIn(duration:900.ms),
      const SizedBox(width:12),
      const Expanded(child:Text(
        'Currently available for freelance\nand full-time opportunities.',
        style:TextStyle(fontFamily:'Inter', fontSize:13,
          color:AppColors.textSecond, height:1.5))),
    ]),
  );
}
