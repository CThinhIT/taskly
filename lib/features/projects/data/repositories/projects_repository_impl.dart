import '../../domain/entities/board_column.dart';
import '../../domain/repositories/projects_repository.dart';
import '../datasources/projects_local_datasource.dart';

class ProjectsRepositoryImpl implements ProjectsRepository {
  const ProjectsRepositoryImpl(this._dataSource);

  final ProjectsLocalDataSource _dataSource;

  @override
  Future<List<BoardColumn>> getBoard() => _dataSource.fetchBoard();
}
