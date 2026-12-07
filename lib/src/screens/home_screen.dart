import 'package:flutter/material.dart';
import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';
import 'project_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onProjects;
  final VoidCallback onContact;

  const HomeScreen({super.key, required this.onProjects, required this.onContact});

  @override
  Widget build(BuildContext context) {
    final profile = PortfolioData.profile;
    final palette = AppPalette.of(context);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(top: 24, bottom: 140),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hey, I am', style: TextStyle(fontSize: 14, color: palette.textMuted)),
                          const SizedBox(height: 6),
                          GradientText(
                            profile.fullName,
                            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -0.5),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            profile.role,
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: palette.text),
                          ),
                          const SizedBox(height: 10),
                          Text(profile.tagline, style: TextStyle(fontSize: 13, height: 1.5, color: palette.textMuted)),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),
                    AvatarCircle(size: 72, initials: profile.initials, fontSize: 26),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    for (var i = 0; i < PortfolioData.stats.length; i++) ...[
                      if (i > 0) const SizedBox(width: 12),
                      Expanded(child: StatCard(stat: PortfolioData.stats[i])),
                    ],
                  ],
                ),
                const SizedBox(height: 28),
                SectionHeader(title: 'Featured Projects', action: 'See all', onAction: onProjects),
                const SizedBox(height: 4),
              ],
            ),
          ),
          SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, i) {
                final project = PortfolioData.projects[i];
                return Padding(
                  padding: EdgeInsets.only(left: i == 0 ? 20 : 0, right: i == 3 ? 20 : 0),
                  child: SizedBox(
                    width: 230,
                    child: ProjectCard(
                      project: project,
                      onTap: () => Navigator.of(
                        context,
                      ).push(MaterialPageRoute(builder: (_) => ProjectDetailScreen(project: project))),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 28),
                Material(
                  borderRadius: BorderRadius.circular(18),
                  color: palette.primary,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: onContact,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        gradient: palette.gradient,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: palette.primary.withValues(alpha: 0.35),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Let's work together",
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: palette.onGold),
                          ),
                          const SizedBox(width: 8),
                          Icon(Icons.arrow_forward, size: 18, color: palette.onGold),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
