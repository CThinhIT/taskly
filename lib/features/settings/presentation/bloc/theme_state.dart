part of 'theme_bloc.dart';

class ThemeState extends Equatable {
  const ThemeState({this.mode = ThemeMode.light});

  final ThemeMode mode;

  /// Whether the dark palette is active.
  bool get isDark => mode == ThemeMode.dark;

  ThemeState copyWith({ThemeMode? mode}) {
    return ThemeState(mode: mode ?? this.mode);
  }

  @override
  List<Object?> get props => [mode];
}
