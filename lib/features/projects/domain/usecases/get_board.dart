import '../entities/board_column.dart';
import '../repositories/projects_repository.dart';

class GetBoard {
  const GetBoard(this._repository);

  final ProjectsRepository _repository;

  Future<List<BoardColumn>> call() => _repository.getBoard();
}
