import 'package:fpdart/fpdart.dart';
import 'package:flutter_demo/core/typedefs/typedefs.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/data/datasources/remote/demo_projects_response.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/data/models/projects_response_data_model.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/domain/repositories/projects_repository.dart';

class ProjectsRepositoryImpl extends ProjectsRepository{
  @override
  FutureEither<List<ProjectsResponseDataModel>> getAllProjects() async {
    try {
      final raw = projectsMockJson['data'];
      if (raw == null || raw is! List) {
        return Future.value(Left(Failure(error: 'no_data', message: 'No projects found in mock json')));
      }

      final List<ProjectsResponseDataModel> projects = raw
          .map((e) => ProjectsResponseDataModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();

      return Future.value(Right(projects));
    } catch (e) {
      // Keep the error simple; stack trace not required here
      return Future.value(Left(Failure(error: e.toString(), message: 'Failed to load projects')));
    }
  }
}