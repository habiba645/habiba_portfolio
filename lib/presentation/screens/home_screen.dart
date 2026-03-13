// lib/presentation/screens/home_screen.dart
// Assembles ALL 7 sections in spec order:
// Hero → About (Summary) → Skills → Services → Projects → Leadership → Contact → Footer

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/providers/scroll_provider.dart';
import '../widgets/about_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/footer.dart';
import '../widgets/hero_section.dart';
import '../widgets/leadership_section.dart';
import '../widgets/navbar.dart';
import '../widgets/projects_section.dart';
import '../widgets/services_section.dart';
import '../widgets/skills_section.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollCtrl = ref.watch(scrollControllerProvider);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(AppConstants.navbarHeight),
        child: Navbar(scrollController: scrollCtrl),
      ),
      body: SingleChildScrollView(
        controller: scrollCtrl,
        child: Column(children: [
          // 1 — Hero
          Container(key: SectionKeys.hero, child: const HeroSection()),
          // 2 — Professional Summary & Education
          const AboutSection(),
          // 3 — Skills
          const SkillsSection(),
          // 4 — Services
          const ServicesSection(),
          // 5 — Projects
          const ProjectsSection(),
          // 6 — Leadership & Activities
          const LeadershipSection(),
          // 7 — Contact
          const ContactSection(),
          // Footer
          const Footer(),
        ]),
      ),
    );
  }
}
