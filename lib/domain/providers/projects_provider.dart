// lib/domain/providers/projects_provider.dart
// To add a project: append a new ProjectModel to _projects below.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/project_model.dart';
import '../../core/constants/app_constants.dart';

final projectsProvider = StateProvider<List<ProjectModel>>((ref) => _projects);

const _projects = <ProjectModel>[

  // ── 1. Flexi ─────────────────────────────────────────────────
  ProjectModel(
    title: 'Flexi',
    subtitle: 'AI Fitness Coaching App',
    description:
        'AI-powered mobile fitness coaching application that analyses body posture '
        'and provides real-time feedback during exercises. Built with Flutter, '
        'backed by a computer-vision API, and driven by a state-machine workout flow.',
    features: [
      'AI posture detection & real-time exercise feedback',
      'Exercise session tracking with state machine logic',
      'Responsive Flutter UI with smooth animations',
      'Backend API integration for AI inference',
      'Firebase push notifications for reminders',
    ],
    contributions: [
      'Implemented all Flutter UI components & screens',
      'Integrated backend REST APIs end-to-end',
      'Built state machine logic for workout sessions',
      'Participated in pull request reviews',
      'Collaborated with backend & AI teams on architecture',
      'Contributed to architecture discussions & documentation',
    ],
    imageAsset: AppConstants.flexiImage,
    videoAsset: AppConstants.flexiVideo,
    techStack: ['Flutter', 'Dart', 'Firebase', 'Git', 'GitHub', 'Postman', 'ClickUp'],
    role: 'Flutter Developer',
    isTeam: true,
    codeAvailable: false,
    githubLink: null,
    impact: 'Delivered production-ready MVP; showcased at university demo day.',
  ),

  // ── 2. Image Processing App ──────────────────────────────────
  ProjectModel(
    title: 'Image Processing App',
    subtitle: 'Mobile AI Processing Client',
    description:
        'A Flutter mobile app that uploads images to a FastAPI AI backend, '
        'processes them server-side, and renders results in real time. '
        'Clean loading/error states and a solid upload pipeline.',
    features: [
      'Image picker – gallery & camera support',
      'HTTP multipart upload to FastAPI backend',
      'Real-time display of AI-processed results',
      'Loading shimmer & error-state handling',
    ],
    contributions: [
      'Built the entire Flutter mobile application',
      'Designed and implemented all UI screens',
      'Integrated backend APIs for image upload & retrieval',
      'Handled image uploads with proper error handling',
    ],
    imageAsset: AppConstants.imageProcessingImage,
    videoAsset: AppConstants.imageProcessingVideo,
    techStack: ['Flutter', 'Dart', 'FastAPI', 'REST API', 'Git'],
    role: 'Flutter Developer – Full app, UI & API integration',
    isTeam: true,
    codeAvailable: true,
    githubLink: 'https://github.com/noureleman404/imageProcessing',
    impact: 'Seamless Flutter–Python AI pipeline; used as team reference architecture.',
  ),

  // ── 3. GEE-P ─────────────────────────────────────────────────
  ProjectModel(
    title: 'GEE-P',
    subtitle: 'Vegetation & Climate Trends Platform',
    description:
        'A cloud-based geospatial platform analysing vegetation and climate '
        'trends in Egyptian protected areas using remote sensing data and '
        'machine learning. Flutter Web frontend connected to a FastAPI backend '
        'with rich geospatial data visualisation.',
    features: [
      'Interactive map with region-selector & zoom',
      'NDVI vegetation index trends by year range',
      'Climate data overlays with multi-layer comparison',
      'Dynamic charts synced to geospatial selections',
      'Responsive Flutter Web for desktop & mobile',
    ],
    contributions: [
      'Developed Flutter Web UI & responsive layouts',
      'Integrated FastAPI backend endpoints',
      'Visualised geospatial data in interactive charts',
      'Collaborated with backend & data science teams',
    ],
    imageAsset: AppConstants.geepImage,
    extraImages: AppConstants.geepImages,
    techStack: ['Flutter Web', 'Dart', 'FastAPI', 'Python', 'Remote Sensing', 'ML', 'Git'],
    role: 'Flutter Web Developer',
    isTeam: true,
    codeAvailable: true,
    githubLink: 'https://github.com/CareCode-org/GEE-P',
    impact: 'End-to-end geospatial tool presented to faculty as full-stack academic product.',
  ),

  // ── 4. Fasila ────────────────────────────────────────────────
  ProjectModel(
    title: 'Fasila',
    subtitle: 'Plant E-commerce Website',
    description:
        'A full-stack e-commerce platform for browsing and purchasing plants. '
        'Designed, built, and deployed solo — from database schema to '
        'responsive Bootstrap frontend. Every line of code: mine.',
    features: [
      'Product catalogue with category filtering',
      'Shopping cart & full checkout flow',
      'Seller dashboard – list & manage products',
      'Order management for buyers & sellers',
      'User auth: register / login / sessions',
      'Responsive Bootstrap UI',
    ],
    contributions: [
      'Designed and built the entire platform solo',
      'Developed all PHP backend logic & session handling',
      'Implemented full SQL database schema & queries',
      'Built responsive frontend with HTML/CSS/JS/Bootstrap',
    ],
    imageAsset: AppConstants.fasilaImage,
    videoAsset: AppConstants.fasilaVideo,
    techStack: ['HTML', 'CSS', 'JavaScript', 'Bootstrap', 'PHP', 'SQL'],
    role: 'Solo Developer – Everything',
    isTeam: false,
    codeAvailable: true,
    githubLink: 'https://github.com/habiba645/fasila.git',
    impact: 'Production-grade full-stack app completed solo in one semester.',
  ),
];
