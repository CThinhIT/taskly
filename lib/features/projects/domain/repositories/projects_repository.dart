import '../entities/board_column.dart';

abstract interface class ProjectsRepository {
  Future<List<BoardColumn>> getBoard();
}
