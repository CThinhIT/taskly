import 'package:equatable/equatable.dart';

/// Priority of a board card; mapped to an icon/color in the presentation layer.
enum CardPriority { high, medium, low, none }

/// A single Kanban card.
class ProjectCard extends Equatable {
  const ProjectCard({
    required this.id,
    required this.title,
    this.tag,
    this.priority = CardPriority.none,
    this.date,
    this.comments = 0,
    this.assigneeInitials,
  });

  final String id;
  final String title;
  final String? tag;
  final CardPriority priority;
  final String? date;
  final int comments;
  final String? assigneeInitials;

  @override
  List<Object?> get props =>
      [id, title, tag, priority, date, comments, assigneeInitials];
}

/// A Kanban column holding an ordered list of cards.
class BoardColumn extends Equatable {
  const BoardColumn({
    required this.id,
    required this.title,
    required this.cards,
  });

  final String id;
  final String title;
  final List<ProjectCard> cards;

  int get count => cards.length;

  @override
  List<Object?> get props => [id, title, cards];
}
