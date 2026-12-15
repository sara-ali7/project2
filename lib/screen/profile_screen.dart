import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/project_data.dart';
import '../theme/app_theme.dart';
import '../widgets/contact.dart';
import '../widgets/header.dart';
import '../widgets/project.dart';
import '../widgets/section.dart';
import '../widgets/skeleton.dart';
import '../widgets/skill.dart';

class ProfileScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    });
  }

  void _copyEmail() {
    final email = contacts.first.text;
    Clipboard.setData(ClipboardData(text: email));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied: $email')),
    );
  }

  Widget _buildProjectsList() {
    if (isLoading) {
      return const Column(
        children: [
          ProjectCardSkeleton(),
          SizedBox(height: 12),
          ProjectCardSkeleton(),
        ],
      );
    }

    if (projects.isEmpty) {
      return const Text('No projects to show yet.');
    }

    return Column(
      children: [
        for (int i = 0; i < projects.length; i++) ...[
          ProjectCard(
            title: projects[i].title,
            description: projects[i].description,
            category: projects[i].category,
            color: projects[i].color,
          ),
          if (i < projects.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildCtaBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.gold, AppTheme.goldDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Text(
            'Ready to Work Together?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Looking for a clean mobile or web app? Reach out anytime.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Colors.white70, height: 1.4),
          ),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: _copyEmail,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.textDark,
            ),
            child: const Text('Copy Email'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mutedColor = Theme.of(context).colorScheme.onSurface.withValues(
      alpha: 0.72,
    );

    final header = ProfileHeader(
      name: profileName,
      role: profileRole,
      initials: profileInitials,
      tagline: profileTagline,
      onContactTap: _copyEmail,
    );

    final aboutSection = SectionCard(
      eyebrow: 'About Me',
      title: 'Your Flutter',
      highlightWord: 'Specialist',
      child: Text(
        profileBio,
        style: TextStyle(fontSize: 14, color: mutedColor, height: 1.5),
      ),
    );

    final skillsSection = SectionCard(
      eyebrow: 'Skill & Knowledge',
      title: 'Tech Stack',
      highlightWord: 'Tools',
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final skill in skills) SkillChip(label: skill),
        ],
      ),
    );

    final projectsSection = SectionCard(
      eyebrow: 'Portfolio',
      title: 'Featured',
      highlightWord: 'Projects',
      child: _buildProjectsList(),
    );

    final contactSection = SectionCard(
      eyebrow: 'Say Hello',
      title: 'Get in Touch',
      highlightWord: 'Always',
      child: Column(
        children: [
          for (final contact in contacts)
            ContactRow(icon: contact.icon, text: contact.text),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            tooltip: widget.isDark ? 'Switch to light mode' : 'Switch to dark mode',
            onPressed: widget.onToggleTheme,
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 600;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 320,
                              child: Column(
                                children: [
                                  header,
                                  const SizedBox(height: 16),
                                  contactSection,
                                ],
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                children: [
                                  aboutSection,
                                  const SizedBox(height: 16),
                                  skillsSection,
                                  const SizedBox(height: 16),
                                  projectsSection,
                                  const SizedBox(height: 16),
                                  _buildCtaBanner(),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            header,
                            const SizedBox(height: 16),
                            aboutSection,
                            const SizedBox(height: 16),
                            skillsSection,
                            const SizedBox(height: 16),
                            projectsSection,
                            const SizedBox(height: 16),
                            _buildCtaBanner(),
                            const SizedBox(height: 16),
                            contactSection,
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

