import 'package:flutter_demo/features/demo_prj_2/features/projects/data/models/projects_response_data_model.dart';

import '../../../../../../core/typedefs/typedefs.dart';

abstract class   ProjectsRepository {

  FutureEither<List<ProjectsResponseDataModel>> getAllProjects();

}