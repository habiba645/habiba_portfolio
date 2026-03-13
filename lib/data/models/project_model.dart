// lib/data/models/project_model.dart

class ProjectModel {
  final String title;
  final String subtitle;        // one-liner tagline
  final String description;
  final List<String> features;
  final List<String> contributions;
  final String? videoAsset;
  final String imageAsset;
  final List<String>? extraImages;
  final List<String> techStack;
  final String role;
  final bool isTeam;
  final bool codeAvailable;
  final String? githubLink;
  final String impact;

  const ProjectModel({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.features,
    required this.contributions,
    this.videoAsset,
    required this.imageAsset,
    this.extraImages,
    required this.techStack,
    required this.role,
    required this.isTeam,
    required this.codeAvailable,
    this.githubLink,
    required this.impact,
  });
}
