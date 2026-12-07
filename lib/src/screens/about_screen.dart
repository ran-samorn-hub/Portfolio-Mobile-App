import 'package:flutter/material.dart';

import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = PortfolioData.profile;
    final palette = AppPalette.of(context);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 140),
        children: [
          Text(
            'About Me',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: palette.text,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: palette.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AvatarCircle(size: 56, initials: profile.initials, fontSize: 20),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            profile.fullName,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: palette.text,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            profile.role,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: palette.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  profile.bio,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: palette.textMuted,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: palette.primary),
                    const SizedBox(width: 6),
                    Text(
                      profile.location,
                      style: TextStyle(fontSize: 13, color: palette.textMuted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const SectionHeader(title: 'Skills'),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: palette.border),
            ),
            child: Column(
              children: [
                for (var i = 0; i < PortfolioData.skills.length; i++) ...[
                  if (i > 0) const SizedBox(height: 18),
                  SkillBar(skill: PortfolioData.skills[i]),
                ],
              ],
            ),
          ),
          const SizedBox(height: 28),
          const SectionHeader(title: 'Experience'),
          Column(
            children: [
              for (var i = 0; i < PortfolioData.experiences.length; i++)
                TimelineItem(
                  experience: PortfolioData.experiences[i],
                  isLast: i == PortfolioData.experiences.length - 1,
                ),
            ],
          ),
          const SizedBox(height: 28),
          const SectionHeader(title: 'Education'),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: palette.border),
            ),
            child: Column(
              children: [
                for (var i = 0; i < PortfolioData.education.length; i++) ...[
                  if (i > 0) const Divider(height: 24, color: Colors.transparent),
                  EducationItem(education: PortfolioData.education[i]),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
