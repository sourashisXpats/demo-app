import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:flutter_demo/features/demo_prj_2/features/projects/domain/usecases/projects_usecase.dart';
import 'package:flutter_demo/core/typedefs/typedefs.dart';
import '../../data/mappers/projects_response_to_ui_mapper.dart';
import '../../data/models/project_data_model.dart';
import '../../data/models/projects_response_data_model.dart';

final expandedProjectsProvider =
StateProvider.autoDispose<Map<int, bool>>((ref) => {});

final projectsProvider = FutureProvider.autoDispose<List<ProjectDataModel>>((ref) async {
  final usecase = ProjectsUseCase(ProjectsRepositoryImpl());
  final Either<Failure, List<ProjectsResponseDataModel>> lOrR = await usecase.getAllProjects();

  return lOrR.fold(
    (l) => throw Exception(l.message ?? l.error ?? 'unknown error'),
    (r) => r.map((e) => e.toProjectDataModel()).toList(),
  );
});
