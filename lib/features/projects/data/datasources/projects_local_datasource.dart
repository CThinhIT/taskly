import '../../domain/entities/board_column.dart';

abstract interface class ProjectsLocalDataSource {
  Future<List<BoardColumn>> fetchBoard();
}

class InMemoryProjectsDataSource implements ProjectsLocalDataSource {
  const InMemoryProjectsDataSource();

  @override
  Future<List<BoardColumn>> fetchBoard() async => const [
        BoardColumn(
          id: 'backlog',
          title: 'Backlog',
          cards: [
            ProjectCard(
              id: 'c1',
              title: 'Audit competitor dashboards',
              tag: 'Research',
              priority: CardPriority.low,
              date: 'Aug 2',
              comments: 2,
              assigneeInitials: 'SL',
            ),
            ProjectCard(
              id: 'c2',
              title: 'Define analytics events for v2',
              tag: 'Data',
              priority: CardPriority.medium,
              date: 'Aug 4',
              comments: 1,
              assigneeInitials: 'MD',
            ),
            ProjectCard(
              id: 'c3',
              title: 'Draft billing settings copy',
              tag: 'Content',
              date: 'Aug 5',
              assigneeInitials: 'NP',
            ),
          ],
        ),
        BoardColumn(
          id: 'todo',
          title: 'To Do',
          cards: [
            ProjectCard(
              id: 'c4',
              title: 'Wire up empty states across app',
              tag: 'Frontend',
              priority: CardPriority.high,
              date: 'Jul 28',
              comments: 4,
              assigneeInitials: 'AM',
            ),
            ProjectCard(
              id: 'c5',
              title: 'Implement dark mode tokens',
              tag: 'Design',
              priority: CardPriority.medium,
              date: 'Jul 29',
              comments: 3,
              assigneeInitials: 'JO',
            ),
            ProjectCard(
              id: 'c6',
              title: 'Auth error handling polish',
              tag: 'Backend',
              priority: CardPriority.high,
              date: 'Jul 30',
              assigneeInitials: 'SL',
            ),
          ],
        ),
        BoardColumn(
          id: 'in_progress',
          title: 'In Progress',
          cards: [
            ProjectCard(
              id: 'c7',
              title: 'Dashboard redesign — grid layout',
              tag: 'Design',
              priority: CardPriority.high,
              date: 'Today',
              comments: 6,
              assigneeInitials: 'AM',
            ),
            ProjectCard(
              id: 'c8',
              title: 'Migrate charts to new theme',
              tag: 'Frontend',
              priority: CardPriority.medium,
              date: 'Jul 26',
              comments: 2,
              assigneeInitials: 'MD',
            ),
          ],
        ),
        BoardColumn(
          id: 'in_review',
          title: 'In Review',
          cards: [
            ProjectCard(
              id: 'c9',
              title: 'Sidebar navigation refactor',
              tag: 'Frontend',
              priority: CardPriority.low,
              date: 'Jul 24',
              comments: 5,
              assigneeInitials: 'JO',
            ),
            ProjectCard(
              id: 'c10',
              title: 'Billing plans micro-copy review',
              tag: 'Content',
              date: 'Jul 23',
              comments: 1,
              assigneeInitials: 'NP',
            ),
          ],
        ),
        BoardColumn(
          id: 'done',
          title: 'Done',
          cards: [
            ProjectCard(
              id: 'c11',
              title: 'Onboarding checklist',
              tag: 'Product',
              date: 'Jul 20',
              assigneeInitials: 'SL',
            ),
            ProjectCard(
              id: 'c12',
              title: 'Ship auth service v1',
              tag: 'Backend',
              date: 'Jul 18',
              comments: 8,
              assigneeInitials: 'JO',
            ),
          ],
        ),
      ];
}
