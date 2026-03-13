# Habiba Salah — Flutter Portfolio
> Flutter 3.24+ · Clean Architecture · Riverpod · Dark Mode · Fully Responsive

## 🚀 Quick Start

```bash
cd habiba_portfolio
flutter pub get
flutter run -d chrome
```

---

## 📋 Sections (in order)

| # | Section | Key content |
|---|---------|-------------|
| 1 | **Hero** | Animated particles · cycling roles · tech icon grid · nerd quote |
| 2 | **About / Summary** | Professional summary · education timeline · profile photo |
| 3 | **Skills** | 5 categories · hover-to-reveal glow cards |
| 4 | **Services** | 6 service cards with icons |
| 5 | **Projects** | 3D tab deck · 6 content layers · contributions toggle |
| 6 | **Leadership** | Enactus · STEM · entrepreneurship · quote |
| 7 | **Contact** | mailto form · GitHub · LinkedIn · Email · WhatsApp |
|   | **Footer** | Logo · copyright · 4 social icons |

---

## 🔁 Fill In Your Real Info

### 1. Links — `lib/core/constants/app_constants.dart`

```dart
static const String cvUrl       = 'https://drive.google.com/YOUR-CV-LINK';
static const String githubUrl   = 'https://github.com/habiba645';
static const String linkedinUrl = 'https://linkedin.com/in/YOUR-HANDLE';
static const String email       = 'your@email.com';
static const String whatsapp    = '+20XXXXXXXXXX';
```

### 2. Assets — drop your real files into `assets/`

| What | File path |
|------|-----------|
| Profile photo | `assets/images/profile.png` |
| Flexi GIF | `assets/images/flexi.gif` |
| Flexi video | `assets/videos/flexi_demo.mp4` |
| Image Processing screenshot | `assets/images/image_processin_app.jpg` |
| Image Processing video | `assets/videos/img_proc_demo.mp4` |
| GEE-P (main) | `assets/images/gee_full_screen.jpg` |
| GEE-P analytics | `assets/images/gee_analytics.jpg` |
| GEE-P region | `assets/images/gee_choose_regi_on.jpg` |
| GEE-P vegetation | `assets/images/gee_vigitation_year_selection.jpg` |
| Fasila screenshot | `assets/images/facela.png` |
| Fasila video | `assets/videos/Home - Fasela_demo.mp4` |

---

## ➕ Add a New Project

In `lib/domain/providers/projects_provider.dart`, append:

```dart
ProjectModel(
  title: 'My New Project',
  subtitle: 'Short tagline',
  description: '...',
  features: ['Feature 1', 'Feature 2'],
  contributions: ['What I did 1', 'What I did 2'],
  imageAsset: 'assets/images/new_project.jpg',
  techStack: ['Flutter', 'Firebase'],
  role: 'Flutter Developer',
  isTeam: false,
  codeAvailable: true,
  githubLink: 'https://github.com/...',
  impact: 'Impact sentence.',
),
```

---

## 🌐 Deploy

```bash
flutter build web --release
# Deploy build/web/ to Firebase, GitHub Pages, Netlify, etc.
```
