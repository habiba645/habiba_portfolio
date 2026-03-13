// core/constants/app_constants.dart

class AppConstants {
  AppConstants._();

  // ── Identity ──────────────────────────────────────────────────
  static const String name    = 'Habiba Salah';
  static const String role1   = 'mobile app Developer';
  static const String role2   = 'Full-Stack web Developer';
  static const String tagline = 'Building real applications with Flutter, APIs, and AI integrations.';
  static const String humor   = 'Debugging reality one semicolon at a time.';

  // ── Professional Summary ──────────────────────────────────────
  static const String summary =
      "I'm a Computer Science student at the Faculty of Computer & Informatics "
      "who builds things that actually work cross-platform Flutter apps, "
      "full-stack web systems, and AI-integrated tools. "
      "My focus is clean architecture, readable code, and shipping products that "
      "solve real problems for real people.";

  // ── Links  🔁 Replace ALL of these ───────────────────────────
  static const String cvUrl       = 'https://drive.google.com/file/d/14392SYDWbeg0stdKbReBQ6m_0OMPvBkU/view?usp=drive_link';
  static const String githubUrl   = 'https://github.com/habiba645';
  static const String linkedinUrl = 'https://www.linkedin.com/in/-habiba-salah';
  static const String email       = 'habibasalahsaad@gmail.com';
  static const String whatsapp    = '+201229958075';

  // ── Assets ────────────────────────────────────────────────────
  static const String profileImage         = 'assets/images/profile.jpg';
  static const String flexiImage           = 'assets/images/flexi.gif';
  static const String flexiVideo           = 'assets/videos/flexi_demo.mp4';
  static const String imageProcessingImage = 'assets/images/image_processin_app.jpeg';
  static const String imageProcessingVideo = 'assets/videos/img_proc_demo.mp4';
  static const String geepImage            = 'assets/images/gee_full_screen.jpg';
  static const String fasilaImage          = 'assets/images/facela.png';
  static const String fasilaVideo          = 'assets/videos/Home - Fasela_demo.mp4';

  static const List<String> geepImages = [
    'assets/images/gee_full_screen.jpg',
    'assets/images/gee_analytics.jpg',
    'assets/images/gee_choose_regi_on.jpg',
    'assets/images/gee_vigitation_year_selection.jpg',
  ];

  // ── Layout ────────────────────────────────────────────────────
  static const double maxContentWidth  = 1140.0;
  static const double navbarHeight     = 68.0;
  static const double mobileBreakpoint = 700.0;
  static const double tabletBreakpoint = 1000.0;

  // ── Nav items (order = scroll order) ─────────────────────────
  static const List<String> navItems = [
    'About', 'Skills', 'Services', 'Projects', 'Leadership', 'Contact',
  ];
}
