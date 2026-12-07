import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'src/controllers/projects_controller.dart';
import 'src/controllers/shell_controller.dart';
import 'src/screens/about_screen.dart';
import 'src/screens/contact_screen.dart';
import 'src/screens/home_screen.dart';
import 'src/screens/projects_screen.dart';
import 'src/theme/app_theme.dart';
import 'src/widgets/liquid_glass_nav_bar.dart';

void main() {
  Get.put(ShellController());
  Get.put(ProjectsController());
  runApp(const PortfolioApp());
}

class PortfolioApp extends GetView<ShellController> {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => MaterialApp(
        title: 'Portfolio',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: controller.themeMode.value,
        home: const ShellScreen(),
      ),
    );
  }
}

class ShellScreen extends GetView<ShellController> {
  const ShellScreen({super.key});

  bool get _isMobilePlatform => switch (defaultTargetPlatform) {
    .android => true,
    .iOS => true,
    _ => false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: switch (_isMobilePlatform) {
        true => Obx(_featuresWidget),
        _ => _largerSizedWidget(),
      },
    );
  }

  Widget _largerSizedWidget() {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 750),
        child: Column(
          crossAxisAlignment: .center,
          children: [
            SizedBox(height: 5),
            Flexible(child: _bottomNavBar()),
            Expanded(child: _featuresWidget()),
          ],
        ),
      ),
    );
  }

  Widget _featuresWidget() {
    return Stack(
      children: [
        Stack(
          children: [
            _animationPosition(
              HomeScreen(onProjects: () => controller.selectTab(1), onContact: () => controller.selectTab(3)),
              controller.tabIndex.value == 0,
            ),
            _animationPosition(const ProjectsScreen(), controller.tabIndex.value == 1),
            _animationPosition(
              AboutScreen(key: ValueKey<int>(2)),
              controller.tabIndex.value == 2,
              key: ValueKey<int>(2),
            ),
            _animationPosition(ContactScreen(), controller.tabIndex.value == 3),
          ],
        ),
        if (_isMobilePlatform) _bottomNavBar(),
      ],
    );
  }

  Widget _bottomNavBar() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: LiquidGlassNavigationBar(
        selectedIndex: controller.tabIndex.value,
        onSelected: controller.selectTab,
        destinations: const [
          LiquidGlassDestination(icon: Icons.maps_home_work_sharp, selectedIcon: Icons.maps_home_work_sharp),
          LiquidGlassDestination(icon: Icons.grid_view_outlined, selectedIcon: Icons.grid_view),
          LiquidGlassDestination(icon: Icons.person_outline, selectedIcon: Icons.person),
          LiquidGlassDestination(icon: Icons.mail_outline, selectedIcon: Icons.mail),
        ],
      ),
    );
  }

  Widget _animationPosition(Widget child, bool toggle, {Key? key}) {
    return AnimatedPositioned(
      top: !toggle ? 150 : 0,
      right: 0,
      left: 0,
      bottom: 0,
      key: key,
      duration: Duration(milliseconds: 350),
      child: AnimatedOpacity(
        duration: Duration(milliseconds: 250),
        opacity: toggle ? 1 : 0,
        child: IgnorePointer(ignoring: !toggle, child: child),
      ),
    );
  }
}
