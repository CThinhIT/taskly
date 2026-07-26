import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/theme/app_theme.dart';
import '../features/auth/data/datasources/auth_remote_datasource.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/usecases/login_user.dart';
import '../features/auth/domain/usecases/register_user.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/auth/presentation/pages/auth_flow.dart';
import '../features/calendar/data/datasources/calendar_local_datasource.dart';
import '../features/calendar/data/repositories/calendar_repository_impl.dart';
import '../features/calendar/domain/usecases/get_events.dart';
import '../features/calendar/presentation/bloc/calendar_bloc.dart';
import '../features/dashboard/data/datasources/dashboard_local_datasource.dart';
import '../features/dashboard/data/repositories/dashboard_repository_impl.dart';
import '../features/dashboard/domain/usecases/get_dashboard.dart';
import '../features/dashboard/presentation/bloc/dashboard_bloc.dart';
import '../features/projects/data/datasources/projects_local_datasource.dart';
import '../features/projects/data/repositories/projects_repository_impl.dart';
import '../features/projects/domain/usecases/get_board.dart';
import '../features/projects/presentation/bloc/projects_bloc.dart';
import '../features/settings/data/datasources/profile_local_datasource.dart';
import '../features/settings/data/repositories/profile_repository_impl.dart';
import '../features/settings/domain/usecases/get_profile.dart';
import '../features/settings/presentation/bloc/profile_bloc.dart';
import '../features/settings/presentation/bloc/theme_bloc.dart';
import '../features/tasks/data/datasources/task_local_datasource.dart';
import '../features/tasks/data/repositories/task_repository_impl.dart';
import '../features/tasks/domain/usecases/add_task.dart';
import '../features/tasks/domain/usecases/delete_task.dart';
import '../features/tasks/domain/usecases/get_tasks.dart';
import '../features/tasks/domain/usecases/toggle_task.dart';
import '../features/tasks/presentation/bloc/tasks_bloc.dart';
import 'app_shell.dart';

/// Root widget and composition root. Builds the (currently mock) data layer,
/// wires use cases, and provides one bloc per feature to the widget tree.
class TaskerApp extends StatelessWidget {
  TaskerApp({super.key});

  // Data layer (swap these mock sources for real ones without touching the
  // domain or presentation layers).
  final _authRepository = const AuthRepositoryImpl(MockAuthDataSource());
  final _taskRepository = TaskRepositoryImpl(InMemoryTaskDataSource());
  final _dashboardRepository =
      const DashboardRepositoryImpl(InMemoryDashboardDataSource());
  final _calendarRepository =
      const CalendarRepositoryImpl(InMemoryCalendarDataSource());
  final _projectsRepository =
      const ProjectsRepositoryImpl(InMemoryProjectsDataSource());
  final _profileRepository =
      const ProfileRepositoryImpl(InMemoryProfileDataSource());

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeBloc()),
        BlocProvider(
          create: (_) => AuthBloc(
            loginUser: LoginUser(_authRepository),
            registerUser: RegisterUser(_authRepository),
          ),
        ),
        BlocProvider(
          create: (_) => TasksBloc(
            getTasks: GetTasks(_taskRepository),
            toggleTask: ToggleTask(_taskRepository),
            addTask: AddTask(_taskRepository),
            deleteTask: DeleteTask(_taskRepository),
          )..add(const TasksLoaded()),
        ),
        BlocProvider(
          create: (_) =>
              DashboardBloc(getDashboard: GetDashboard(_dashboardRepository))
                ..add(const DashboardLoaded()),
        ),
        BlocProvider(
          create: (_) => CalendarBloc(getEvents: GetEvents(_calendarRepository))
            ..add(const CalendarLoaded()),
        ),
        BlocProvider(
          create: (_) => ProjectsBloc(getBoard: GetBoard(_projectsRepository))
            ..add(const ProjectsLoaded()),
        ),
        BlocProvider(
          create: (_) =>
              ProfileBloc(getProfile: GetProfile(_profileRepository))
                ..add(const ProfileRequested()),
        ),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: 'Taskly',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeState.mode,
            home: BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                if (state.status == AuthStatus.authenticated) {
                  return const AppShell();
                }
                return AuthFlow(onAuthenticated: () {});
              },
            ),
          );
        },
      ),
    );
  }
}
