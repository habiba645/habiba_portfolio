// lib/domain/providers/scroll_provider.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final scrollControllerProvider = Provider<ScrollController>((ref) {
  final c = ScrollController();
  ref.onDispose(c.dispose);
  return c;
});

class SectionKeys {
  static final hero       = GlobalKey();
  static final about      = GlobalKey();
  static final skills     = GlobalKey();
  static final services   = GlobalKey();
  static final projects   = GlobalKey();
  static final leadership = GlobalKey();
  static final contact    = GlobalKey();

  static GlobalKey keyFor(String label) {
    switch (label.toLowerCase()) {
      case 'about':      return about;
      case 'skills':     return skills;
      case 'services':   return services;
      case 'projects':   return projects;
      case 'leadership': return leadership;
      case 'contact':    return contact;
      default:           return hero;
    }
  }
}

void scrollToSection(GlobalKey key) {
  final ctx = key.currentContext;
  if (ctx == null) return;
  Scrollable.ensureVisible(
    ctx,
    duration: const Duration(milliseconds: 750),
    curve: Curves.easeInOutCubic,
  );
}
