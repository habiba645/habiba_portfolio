// presentation/widgets/projects_section.dart
// ════════════════════════════════════════════════════════════════════
// Clean orbital carousel + polished detail panel
// ════════════════════════════════════════════════════════════════════

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';
import '../../core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/project_model.dart';
import '../../domain/providers/projects_provider.dart';
import '../../domain/providers/scroll_provider.dart';
import 'section_header.dart';

final _expandProvider = StateProvider<int?>((ref) => null);
const _kVirtual = 10000;

class ProjectsSection extends ConsumerStatefulWidget {
  const ProjectsSection({super.key});
  @override ConsumerState<ProjectsSection> createState() => _State();
}

class _State extends ConsumerState<ProjectsSection> {
  late PageController _pc;
  final _realCount = 4;
  double _currentPage = 0;

  @override
  void initState() {
    super.initState();
    final start = (_kVirtual ~/ 2) - ((_kVirtual ~/ 2) % _realCount);
    _currentPage = start.toDouble();
    _pc = PageController(initialPage: start, viewportFraction: 0.72);
    _pc.addListener(() => setState(() => _currentPage = _pc.page ?? 0));
  }

  @override void dispose() { _pc.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final projects = ref.watch(projectsProvider);
    final expanded = ref.watch(_expandProvider);
    final isMobile = context.isMobile;
    final sw = context.screenWidth;
    final cardH = isMobile ? 300.0 : 400.0;

    return Container(
      key: SectionKeys.projects,
      width: double.infinity,
      color: AppColors.bg0,
      child: Column(children: [
        // ── Header ────────────────────────────────────────────────
        Padding(
          padding: EdgeInsets.fromLTRB(isMobile ? 24 : 60, 100, isMobile ? 24 : 60, 0),
          child: Center(child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
            child: const SectionHeader(
              tag: 'Projects',
              title: 'Previous Work',
              subtitle: 'AI • Mobile • Geospatial • E-commerce – swipe to explore 🚀',
            ),
          )),
        ),

        const SizedBox(height: 52),

        // ── Swipe hint ────────────────────────────────────────────
        Row(mainAxisAlignment: MainAxisAlignment.center, children: const [
          FaIcon(FontAwesomeIcons.chevronLeft, size: 10, color: AppColors.textMuted),
          SizedBox(width: 8),
          Text('swipe to browse', style: TextStyle(fontFamily: 'Inter',
            fontSize: 11, color: AppColors.textMuted, letterSpacing: 1.2)),
          SizedBox(width: 8),
          FaIcon(FontAwesomeIcons.chevronRight, size: 10, color: AppColors.textMuted),
        ]),

        const SizedBox(height: 20),

        // ── Carousel ─────────────────────────────────────────────
        SizedBox(
          height: cardH + 40,
          child: PageView.builder(
            controller: _pc,
            physics: const BouncingScrollPhysics(),
            itemCount: _kVirtual,
            itemBuilder: (ctx, vi) {
              final ri = vi % _realCount;
              final offset = (_currentPage - vi).clamp(-2.0, 2.0);
              final isCenter = offset.abs() < 0.4;
              return _OrbitCard(
                project: projects[ri],
                realIndex: ri,
                offset: offset,
                isCenter: isCenter,
                cardHeight: cardH,
                onTap: () {
                  final cur = ref.read(_expandProvider);
                  ref.read(_expandProvider.notifier).state =
                      cur == ri ? null : ri;
                  // scroll to detail if opened
                  if (cur != ri) {
                    Future.delayed(200.ms, () => scrollToSection(SectionKeys.projects));
                  }
                },
              );
            },
          ),
        ),

        // ── Dots ─────────────────────────────────────────────────
        Row(mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_realCount, (i) {
            final active = (_currentPage.round() % _realCount) == i;
            return AnimatedContainer(
              duration: 250.ms,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: active ? 22 : 7, height: 7,
              decoration: BoxDecoration(
                color: active ? AppColors.teal : AppColors.textMuted,
                borderRadius: BorderRadius.circular(4),
                boxShadow: active
                    ? [BoxShadow(color: AppColors.tealGlowMid, blurRadius: 8)]
                    : [],
              ),
            );
          }),
        ),

        const SizedBox(height: 40),

        // ── Detail panel ──────────────────────────────────────────
        if (expanded != null) ...[
          _DetailPanel(
            project: projects[expanded],
            onClose: () => ref.read(_expandProvider.notifier).state = null,
            isMobile: isMobile,
          ),
          const SizedBox(height: 60),
        ],

        const SizedBox(height: 40),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════════════════
// ORBIT CARD — clean, no overlap
// ══════════════════════════════════════════════════════════════════
class _OrbitCard extends StatefulWidget {
  final ProjectModel project;
  final int realIndex;
  final double offset;
  final bool isCenter;
  final double cardHeight;
  final VoidCallback onTap;
  const _OrbitCard({
    required this.project, required this.realIndex, required this.offset,
    required this.isCenter, required this.cardHeight, required this.onTap,
  });
  @override State<_OrbitCard> createState() => _OrbitCardState();
}

class _OrbitCardState extends State<_OrbitCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _lev;
  late Animation<double> _levAnim;
  bool _hov = false;

  @override
  void initState() {
    super.initState();
    _lev = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 2400 + widget.realIndex * 280),
    )..repeat(reverse: true);
    _levAnim = Tween(begin: -6.0, end: 6.0).animate(
      CurvedAnimation(parent: _lev, curve: Curves.easeInOut));
  }

  @override void dispose() { _lev.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final abs = widget.offset.abs();
    final scale   = (1.0 - abs * 0.10).clamp(0.82, 1.0);
    final opacity = (1.0 - abs * 0.30).clamp(0.35, 1.0);

    return AnimatedBuilder(
      animation: _lev,
      builder: (_, __) {
        final levY = widget.isCenter ? _levAnim.value : 0.0;
        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(0, levY),
            child: Transform.scale(
              scale: scale,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) => setState(() => _hov = true),
                onExit:  (_) => setState(() => _hov = false),
                child: GestureDetector(
                  onTap: widget.onTap,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    height: widget.cardHeight,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: widget.isCenter
                            ? AppColors.teal.withOpacity(_hov ? 0.85 : 0.5)
                            : AppColors.border,
                        width: widget.isCenter ? 1.5 : 1,
                      ),
                      boxShadow: widget.isCenter ? [
                        BoxShadow(
                          color: AppColors.teal.withOpacity(_hov ? 0.25 : 0.12),
                          blurRadius: _hov ? 44 : 28, spreadRadius: 0,
                          offset: const Offset(0, 8),
                        ),
                        BoxShadow(
                          color: AppColors.purple.withOpacity(0.08),
                          blurRadius: 60, offset: const Offset(0, 20),
                        ),
                      ] : [BoxShadow(
                        color: Colors.black.withOpacity(0.35),
                        blurRadius: 14, offset: const Offset(0, 6),
                      )],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: _CardFace(
                        project: widget.project,
                        isCenter: widget.isCenter,
                        hov: _hov,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CardFace extends StatelessWidget {
  final ProjectModel project;
  final bool isCenter, hov;
  const _CardFace({required this.project, required this.isCenter, required this.hov});

  @override
  Widget build(BuildContext context) => Stack(children: [
    // Image
    Positioned.fill(child: Image.asset(project.imageAsset,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _PlaceholderBg(project.title))),

    // Gradient scrim — heavier at bottom
    Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [
          Colors.black.withOpacity(0.08),
          Colors.black.withOpacity(0.45),
          AppColors.bg0.withOpacity(0.95),
        ],
        stops: const [0.0, 0.45, 1.0],
      ),
    ))),

    // Top-right stickers
    Positioned(top: 14, right: 14,
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        _Sticker(project.isTeam ? '👥 Team' : '👤 Solo',
          project.isTeam ? AppColors.blue : AppColors.purple),
        const SizedBox(height: 6),
        _Sticker(project.codeAvailable ? '🔓 Open' : '🔒 Private',
          project.codeAvailable ? AppColors.teal : AppColors.textMuted),
      ]),
    ),

    // Bottom info
    Positioned(bottom: 0, left: 0, right: 0,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, children: [
          Text(project.title, style: TextStyle(
            fontFamily: 'SpaceGrotesk',
            fontSize: isCenter ? 22 : 17,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            shadows: [Shadow(color: Colors.black.withOpacity(0.6), blurRadius: 8)],
          )),
          const SizedBox(height: 4),
          Text(project.subtitle, style: TextStyle(
            fontFamily: 'Inter', fontSize: isCenter ? 12 : 11,
            color: isCenter ? AppColors.teal : AppColors.textSecond,
            fontWeight: FontWeight.w500)),
          if (isCenter) ...[
            const SizedBox(height: 12),
            Wrap(spacing: 6, runSpacing: 6,
              children: project.techStack.take(3).map((t) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.bg0.withOpacity(0.75),
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(50)),
                child: Text(t, style: const TextStyle(fontFamily: 'Inter',
                  fontSize: 10, color: AppColors.textSecond, fontWeight: FontWeight.w500)),
              )).toList()),
            const SizedBox(height: 14),
            Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: AppColors.teal.withOpacity(hov ? 1 : 0.9),
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: [BoxShadow(color: AppColors.tealGlowMid, blurRadius: hov ? 16 : 8)],
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: const [
                  FaIcon(FontAwesomeIcons.expand, size: 10, color: AppColors.bg0),
                  SizedBox(width: 6),
                  Text('View Details', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.bg0)),
                ]),
              ),
            ]),
          ],
        ]),
      ),
    ),
  ]);
}

// ══════════════════════════════════════════════════════════════════
// DETAIL PANEL — rich, readable, auto-sliding images
// ══════════════════════════════════════════════════════════════════
class _DetailPanel extends StatefulWidget {
  final ProjectModel project;
  final VoidCallback onClose;
  final bool isMobile;
  const _DetailPanel({required this.project, required this.onClose, required this.isMobile});
  @override State<_DetailPanel> createState() => _DetailPanelState();
}

class _DetailPanelState extends State<_DetailPanel> {
  int  _imgIdx = 0;
  bool _showContribs = false;
  bool _showVideo = false;
  Timer? _autoSlide;
  VideoPlayerController? _vid;

  List<String> get _imgs => widget.project.extraImages ?? [widget.project.imageAsset];
  bool get _hasMultiImg => _imgs.length > 1;
  bool get _hasVideo => widget.project.videoAsset != null &&
      widget.project.videoAsset!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
    if (_hasVideo) {
      _vid = VideoPlayerController.asset(widget.project.videoAsset!)
        ..initialize().then((_) { if (mounted) setState(() {}); });
    }
  }

  void _startAutoSlide() {
    if (!_hasMultiImg) return;
    _autoSlide = Timer.periodic(3500.ms, (_) {
      if (mounted && !_showVideo) {
        setState(() => _imgIdx = (_imgIdx + 1) % _imgs.length);
      }
    });
  }

  void _goImg(int idx) {
    _autoSlide?.cancel();
    setState(() => _imgIdx = idx.clamp(0, _imgs.length - 1));
    _startAutoSlide();
  }

  @override
  void dispose() {
    _autoSlide?.cancel();
    _vid?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final isMobile = widget.isMobile;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 60),
      child: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.bg2,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.teal.withOpacity(0.25), width: 1.5),
            boxShadow: [
              BoxShadow(color: AppColors.teal.withOpacity(0.08), blurRadius: 60),
              BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 40, offset: const Offset(0, 16)),
            ],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // ── MEDIA AREA ──────────────────────────────────────────
            _MediaArea(
              imgs: _imgs, imgIdx: _imgIdx,
              hasMulti: _hasMultiImg, showVideo: _showVideo,
              vid: _vid, title: p.title,
              onClose: widget.onClose,
              onPrev: _hasMultiImg
                  ? () => _goImg((_imgIdx - 1 + _imgs.length) % _imgs.length)
                  : null,
              onNext: _hasMultiImg
                  ? () => _goImg((_imgIdx + 1) % _imgs.length)
                  : null,
              onDot: _goImg,
              onVideoToggle: _hasVideo && _vid != null && _vid!.value.isInitialized
                  ? () {
                      setState(() => _showVideo = !_showVideo);
                      _showVideo ? _vid!.play() : _vid!.pause();
                    }
                  : null,
              isTeam: p.isTeam,
              codeAvailable: p.codeAvailable,
            ),

            // ── CONTENT AREA ────────────────────────────────────────
            Padding(
              padding: EdgeInsets.all(isMobile ? 20 : 36),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                // Title row
                _TitleRow(project: p).animate().fadeIn(delay: 80.ms, duration: 400.ms),
                const SizedBox(height: 6),

                // Role pill
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.purple.withOpacity(0.1),
                    border: Border.all(color: AppColors.purple.withOpacity(0.3)),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text('🎯  ${p.role}', style: const TextStyle(
                    fontFamily: 'Inter', fontSize: 12, color: AppColors.purpleLight,
                    fontWeight: FontWeight.w500)),
                ).animate().fadeIn(delay: 130.ms),

                const SizedBox(height: 24),
                _Divider(),

                // Description
                const SizedBox(height: 24),
                _SectionLabel('📋 Overview'),
                const SizedBox(height: 12),
                Text(p.description, style: const TextStyle(
                  fontFamily: 'Inter', fontSize: 15,
                  color: AppColors.textSecond, height: 1.8))
                    .animate().fadeIn(delay: 170.ms, duration: 500.ms)
                    .slideY(begin: 0.06, curve: Curves.easeOutCubic),

                const SizedBox(height: 20),

                // Impact
                _ImpactCard(text: p.impact)
                    .animate().fadeIn(delay: 210.ms).slideY(begin: 0.06),

                const SizedBox(height: 28),
                _Divider(),
                const SizedBox(height: 28),

                // Two-col: Features + Contributions (side by side on desktop)
                isMobile
                    ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        _FeaturesList(features: p.features),
                        const SizedBox(height: 28),
                        _ContribsToggle(
                          contributions: p.contributions,
                          expanded: _showContribs,
                          onToggle: () => setState(() => _showContribs = !_showContribs),
                        ),
                      ])
                    : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Expanded(child: _FeaturesList(features: p.features)),
                        const SizedBox(width: 32),
                        Expanded(child: _ContribsToggle(
                          contributions: p.contributions,
                          expanded: _showContribs,
                          onToggle: () => setState(() => _showContribs = !_showContribs),
                        )),
                      ]),

                const SizedBox(height: 28),
                _Divider(),
                const SizedBox(height: 28),

                // Tech stack
                _SectionLabel('🔧 Tech Stack'),
                const SizedBox(height: 14),
                Wrap(spacing: 8, runSpacing: 10,
                  children: p.techStack.asMap().entries.map((e) =>
                    _NeonChip(label: e.value, delay: (e.key * 40).ms)
                  ).toList()),

              ]),
            ),
          ]),
        ),
      )),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.04);
  }
}

// ── Media area with auto-slider + nav arrows ──────────────────────
class _MediaArea extends StatelessWidget {
  final List<String> imgs;
  final int imgIdx;
  final bool hasMulti, showVideo;
  final VideoPlayerController? vid;
  final String title;
  final VoidCallback onClose;
  final VoidCallback? onPrev, onNext, onVideoToggle;
  final void Function(int) onDot;
  final bool isTeam, codeAvailable;

  const _MediaArea({
    required this.imgs, required this.imgIdx, required this.hasMulti,
    required this.showVideo, required this.vid, required this.title,
    required this.onClose, required this.onPrev, required this.onNext,
    required this.onVideoToggle, required this.onDot,
    required this.isTeam, required this.codeAvailable,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
    child: AspectRatio(
      aspectRatio: 16 / 7,
      child: Stack(children: [
        // Image / video
        Positioned.fill(
          child: !showVideo
              ? AnimatedSwitcher(
                  duration: 600.ms,
                  transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
                  child: Image.asset(imgs[imgIdx],
                    key: ValueKey(imgIdx),
                    fit: BoxFit.cover, width: double.infinity, height: double.infinity,
                    errorBuilder: (_, __, ___) => _PlaceholderBg(title)),
                )
              : (vid != null && vid!.value.isInitialized
                  ? VideoPlayer(vid!) : const SizedBox.expand()),
        ),

        // Bottom scrim
        Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Colors.transparent, AppColors.bg2.withOpacity(0.5)])))),

        // Close button
        Positioned(top: 14, left: 14, child: _IconPill(
          icon: FontAwesomeIcons.xmark, onTap: onClose)),

        // Stickers top-right
        Positioned(top: 14, right: 14, child: Row(children: [
          _Sticker(isTeam ? '👥 Team' : '👤 Solo',
            isTeam ? AppColors.blue : AppColors.purple),
          const SizedBox(width: 6),
          _Sticker(codeAvailable ? '🔓 Open Source' : '🔒 Private',
            codeAvailable ? AppColors.teal : AppColors.textMuted),
        ])),

        // Prev / Next arrows
        if (hasMulti && !showVideo) ...[
          Positioned(left: 14, top: 0, bottom: 0,
            child: Center(child: _ArrowBtn(
              icon: FontAwesomeIcons.chevronLeft, onTap: onPrev!))),
          Positioned(right: 14, top: 0, bottom: 0,
            child: Center(child: _ArrowBtn(
              icon: FontAwesomeIcons.chevronRight, onTap: onNext!))),
        ],

        // Image count / dots
        if (hasMulti && !showVideo)
          Positioned(bottom: 14, left: 0, right: 0,
            child: Row(mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(imgs.length, (i) => GestureDetector(
                onTap: () => onDot(i),
                child: AnimatedContainer(
                  duration: 250.ms,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == imgIdx ? 20 : 7, height: 7,
                  decoration: BoxDecoration(
                    color: i == imgIdx ? AppColors.teal : AppColors.textMuted.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: i == imgIdx
                        ? [BoxShadow(color: AppColors.tealGlowMid, blurRadius: 6)] : [],
                  ),
                ),
              )),
            ),
          ),

        // Video toggle
        if (onVideoToggle != null)
          Positioned(bottom: 14, right: 14, child: _VideoPill(
            showingVideo: showVideo, onTap: onVideoToggle!)),

        // Image counter badge
        if (hasMulti && !showVideo)
          Positioned(bottom: 14, left: 14, child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.bg0.withOpacity(0.75),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: AppColors.border)),
            child: Text('${imgIdx + 1} / ${imgs.length}',
              style: const TextStyle(fontFamily: 'Inter', fontSize: 10,
                color: AppColors.textSecond, fontWeight: FontWeight.w500)),
          )),
      ]),
    ),
  ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.04, curve: Curves.easeOutCubic);
}

// ── Title row ─────────────────────────────────────────────────────
class _TitleRow extends StatelessWidget {
  final ProjectModel project;
  const _TitleRow({required this.project});
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(project.title, style: const TextStyle(fontFamily: 'SpaceGrotesk',
          fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary,
          height: 1.1)),
        const SizedBox(height: 6),
        Text(project.subtitle, style: const TextStyle(fontFamily: 'Inter',
          fontSize: 14, color: AppColors.teal, fontWeight: FontWeight.w600,
          letterSpacing: 0.2)),
      ])),
      if (project.githubLink != null)
        Padding(
          padding: const EdgeInsets.only(left: 12, top: 4),
          child: _GithubBtn(url: project.githubLink!),
        ),
    ],
  );
}

// ── Section label ─────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);
  @override
  Widget build(BuildContext context) => Text(text, style: const TextStyle(
    fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w700,
    color: AppColors.textPrimary, letterSpacing: 0.3));
}

// ── Divider ───────────────────────────────────────────────────────
class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
    height: 1,
    decoration: BoxDecoration(
      gradient: LinearGradient(colors: [
        Colors.transparent,
        AppColors.border,
        AppColors.border,
        Colors.transparent,
      ])),
  );
}

// ── Impact card ───────────────────────────────────────────────────
class _ImpactCard extends StatelessWidget {
  final String text;
  const _ImpactCard({required this.text});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [AppColors.teal.withOpacity(0.07), AppColors.purple.withOpacity(0.04)]),
      border: Border.all(color: AppColors.teal.withOpacity(0.2)),
      borderRadius: BorderRadius.circular(12)),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 34, height: 34,
        decoration: BoxDecoration(
          color: AppColors.teal.withOpacity(0.12),
          borderRadius: BorderRadius.circular(8)),
        child: const Center(child: FaIcon(FontAwesomeIcons.chartLine,
          size: 14, color: AppColors.teal))),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Impact', style: TextStyle(fontFamily: 'Inter',
          fontSize: 11, fontWeight: FontWeight.w700,
          color: AppColors.teal, letterSpacing: 0.8)),
        const SizedBox(height: 4),
        Text(text, style: const TextStyle(fontFamily: 'Inter',
          fontSize: 13, color: AppColors.textPrimary, height: 1.55)),
      ])),
    ]),
  );
}

// ── Features list ─────────────────────────────────────────────────
class _FeaturesList extends StatelessWidget {
  final List<String> features;
  const _FeaturesList({required this.features});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start, children: [
    _SectionLabel('⚡ Key Features'),
    const SizedBox(height: 14),
    ...features.asMap().entries.map((e) =>
      _BulletItem(text: e.value, delay: (e.key * 60).ms, color: AppColors.teal)),
  ]);
}

// ── Contributions toggle ──────────────────────────────────────────
class _ContribsToggle extends StatelessWidget {
  final List<String> contributions;
  final bool expanded;
  final VoidCallback onToggle;
  const _ContribsToggle({
    required this.contributions, required this.expanded, required this.onToggle});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start, children: [
    GestureDetector(
      onTap: onToggle,
      child: MouseRegion(cursor: SystemMouseCursors.click,
        child: Row(children: [
          _SectionLabel('🛠 My Contributions'),
          const Spacer(),
          AnimatedRotation(
            turns: expanded ? 0.5 : 0,
            duration: 280.ms,
            child: const FaIcon(FontAwesomeIcons.chevronDown,
              size: 11, color: AppColors.teal)),
        ]),
      ),
    ),
    AnimatedCrossFade(
      duration: 300.ms,
      crossFadeState: expanded
          ? CrossFadeState.showSecond
          : CrossFadeState.showFirst,
      firstChild: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text('Tap to expand', style: TextStyle(fontFamily: 'Inter',
          fontSize: 12, color: AppColors.textMuted.withOpacity(0.7),
          fontStyle: FontStyle.italic))),
      secondChild: Padding(
        padding: const EdgeInsets.only(top: 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: contributions.asMap().entries.map((e) =>
            _BulletItem(text: e.value, delay: (e.key * 50).ms,
              color: AppColors.purpleLight)).toList())),
    ),
  ]);
}

// ── Bullet item ───────────────────────────────────────────────────
class _BulletItem extends StatelessWidget {
  final String text;
  final Duration delay;
  final Color color;
  const _BulletItem({required this.text, required this.delay, required this.color});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.only(top: 7),
        child: Container(width: 5, height: 5,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle))),
      const SizedBox(width: 12),
      Expanded(child: Text(text, style: const TextStyle(
        fontFamily: 'Inter', fontSize: 13.5,
        color: AppColors.textSecond, height: 1.65))),
    ]).animate().fadeIn(delay: delay, duration: 300.ms).slideX(begin: -0.04),
  );
}

// ── NeonChip ──────────────────────────────────────────────────────
class _NeonChip extends StatefulWidget {
  final String label; final Duration delay;
  const _NeonChip({required this.label, required this.delay});
  @override State<_NeonChip> createState() => _NeonChipState();
}
class _NeonChipState extends State<_NeonChip> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: AnimatedContainer(
      duration: 180.ms,
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
      decoration: BoxDecoration(
        color: _hov ? AppColors.teal.withOpacity(0.1) : AppColors.bg3,
        border: Border.all(
          color: _hov ? AppColors.teal.withOpacity(0.65) : AppColors.border),
        borderRadius: BorderRadius.circular(50),
        boxShadow: _hov
            ? [BoxShadow(color: AppColors.tealGlowMid, blurRadius: 10)] : [],
      ),
      child: Text(widget.label, style: TextStyle(fontFamily: 'Inter',
        fontSize: 12, fontWeight: FontWeight.w500,
        color: _hov ? AppColors.teal : AppColors.textSecond)),
    ),
  ).animate().fadeIn(delay: widget.delay, duration: 300.ms)
    .scale(begin: const Offset(0.85, 0.85), curve: Curves.easeOutBack);
}

// ── Small shared widgets ──────────────────────────────────────────
class _Sticker extends StatelessWidget {
  final String label; final Color color;
  const _Sticker(this.label, this.color);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: color.withOpacity(0.16),
      border: Border.all(color: color.withOpacity(0.45)),
      borderRadius: BorderRadius.circular(50),
      boxShadow: [BoxShadow(color: color.withOpacity(0.18), blurRadius: 8)]),
    child: Text(label, style: TextStyle(fontFamily: 'Inter', fontSize: 10,
      fontWeight: FontWeight.w700, color: color)),
  );
}

class _IconPill extends StatefulWidget {
  final IconData icon; final VoidCallback onTap;
  const _IconPill({required this.icon, required this.onTap});
  @override State<_IconPill> createState() => _IconPillState();
}
class _IconPillState extends State<_IconPill> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: GestureDetector(onTap: widget.onTap,
      child: AnimatedContainer(duration: 180.ms,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: _hov ? AppColors.bg2 : AppColors.bg0.withOpacity(0.75),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: AppColors.border)),
        child: FaIcon(widget.icon, size: 12,
          color: _hov ? AppColors.textPrimary : AppColors.textSecond))),
  );
}

class _ArrowBtn extends StatefulWidget {
  final IconData icon; final VoidCallback onTap;
  const _ArrowBtn({required this.icon, required this.onTap});
  @override State<_ArrowBtn> createState() => _ArrowBtnState();
}
class _ArrowBtnState extends State<_ArrowBtn> {
  bool _hov = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hov = true),
    onExit:  (_) => setState(() => _hov = false),
    child: GestureDetector(onTap: widget.onTap,
      child: AnimatedContainer(duration: 200.ms,
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: _hov ? AppColors.teal.withOpacity(0.2) : AppColors.bg0.withOpacity(0.65),
          shape: BoxShape.circle,
          border: Border.all(
            color: _hov ? AppColors.teal.withOpacity(0.5) : AppColors.border)),
        child: Center(child: FaIcon(widget.icon, size: 11,
          color: _hov ? AppColors.teal : AppColors.textSecond)))),
  );
}

class _VideoPill extends StatelessWidget {
  final bool showingVideo; final VoidCallback onTap;
  const _VideoPill({required this.showingVideo, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.bg0.withOpacity(0.85),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: AppColors.teal.withOpacity(0.4))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        FaIcon(showingVideo ? FontAwesomeIcons.image : FontAwesomeIcons.play,
          size: 10, color: AppColors.teal),
        const SizedBox(width: 6),
        Text(showingVideo ? 'Screenshot' : 'Demo Video',
          style: const TextStyle(fontFamily: 'Inter', fontSize: 10,
            color: AppColors.teal, fontWeight: FontWeight.w600)),
      ]),
    ));
}

class _GithubBtn extends StatefulWidget {
  final String url;
  const _GithubBtn({required this.url});
  @override State<_GithubBtn> createState() => _GithubBtnState();
}
class _GithubBtnState extends State<_GithubBtn> {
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
      child: AnimatedContainer(duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: _hov ? AppColors.bg3 : Colors.transparent,
          border: Border.all(color: _hov ? AppColors.teal : AppColors.border),
          borderRadius: BorderRadius.circular(10)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          FaIcon(FontAwesomeIcons.github, size: 14,
            color: _hov ? AppColors.teal : AppColors.textSecond),
          const SizedBox(width: 8),
          Text('View Code', style: TextStyle(fontFamily: 'Inter', fontSize: 13,
            fontWeight: FontWeight.w600,
            color: _hov ? AppColors.teal : AppColors.textSecond)),
        ]),
      ),
    ),
  );
}

class _PlaceholderBg extends StatelessWidget {
  final String title;
  const _PlaceholderBg(this.title);
  @override
  Widget build(BuildContext context) => Container(
    color: AppColors.bg3,
    child: Center(child: Text(title.isNotEmpty ? title[0] : '?',
      style: TextStyle(fontFamily: 'SpaceGrotesk', fontSize: 80,
        fontWeight: FontWeight.w800,
        color: AppColors.teal.withOpacity(0.18)))),
  );
}