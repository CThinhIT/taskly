part of 'projects_bloc.dart';

enum ProjectsStatus { initial, loading, success, failure }

class ProjectsState extends Equatable {
  const ProjectsState({
    this.status = ProjectsStatus.initial,
    this.columns = const [],
  });

  final ProjectsStatus status;
  final List<BoardColumn> columns;

  ProjectsState copyWith({
    ProjectsStatus? status,
    List<BoardColumn>? columns,
  }) {
    return ProjectsState(
      status: status ?? this.status,
      columns: columns ?? this.columns,
    );
  }

  @override
  List<Object?> get props => [status, columns];
}
