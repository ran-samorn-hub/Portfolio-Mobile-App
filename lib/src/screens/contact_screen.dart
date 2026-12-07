import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controllers/shell_controller.dart';
import '../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';
import 'message_screen.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 140),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Get in Touch',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: palette.text, letterSpacing: -0.5),
                ),
              ),
              _ThemeToggle(),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Open to freelance and full-time opportunities. '
            'The fastest way to reach me is email.',
            style: TextStyle(fontSize: 13, height: 1.5, color: palette.textMuted),
          ),
          const SizedBox(height: 24),
          for (var i = 0; i < PortfolioData.contacts.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            ContactCard(
              label: PortfolioData.contacts[i].label,
              value: PortfolioData.contacts[i].value,
              icon: PortfolioData.contacts[i].icon,
              onTap: () => _openUrl(PortfolioData.contacts[i].url),
            ),
          ],
          const SizedBox(height: 28),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: palette.primary,
              foregroundColor: palette.onGold,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MessageScreen())),
            icon: const Icon(Icons.edit_note, size: 18),
            label: const Padding(
              padding: EdgeInsets.symmetric(vertical: 6),
              child: Text('Write a Message', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _ThemeToggle extends StatelessWidget {
  const _ThemeToggle();

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: Get.find<ShellController>().toggleTheme,
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: palette.border),
          ),
          child: Icon(
            Theme.of(context).brightness == Brightness.dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            size: 24,
            color: palette.primary,
          ),
        ),
      ),
    );
  }
}
