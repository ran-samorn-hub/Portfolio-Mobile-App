import 'package:get/get.dart';

import '../data/portfolio_data.dart';
import '../models/models.dart';

class ProjectsController extends GetxController {
  final RxString category = 'All'.obs;

  List<Project> get filteredProjects {
    if (category.value == 'All') return PortfolioData.projects;
    return PortfolioData.projects
        .where((p) => p.category == category.value)
        .toList();
  }

  void selectCategory(String value) => category.value = value;
}
