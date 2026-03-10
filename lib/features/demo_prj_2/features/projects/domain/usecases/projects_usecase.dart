import 'package:flutter_demo/core/typedefs/typedefs.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/domain/repositories/projects_repository.dart';

import '../../data/models/projects_response_data_model.dart';

class ProjectsUseCase {
  final ProjectsRepository _projectsRepository;
  ProjectsUseCase(this._projectsRepository);

  FutureEither<List<ProjectsResponseDataModel>> getAllProjects() {
    return _projectsRepository.getAllProjects();
  }
}
