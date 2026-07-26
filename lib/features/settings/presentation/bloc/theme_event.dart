part of 'theme_bloc.dart';

sealed class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object?> get props => [];
}

/// Switches between the light and dark palettes.
class DarkModeToggled extends ThemeEvent {
  const DarkModeToggled(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props => [enabled];
}
