import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'theme_event.dart';
part 'theme_state.dart';

/// Holds the app-wide [ThemeMode] and drives [MaterialApp.themeMode].
///
/// UI-only for now (no persistence). A use case / repository can be wired in
/// later without touching the presentation layer.
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(const ThemeState()) {
    on<DarkModeToggled>(_onDarkModeToggled);
  }

  void _onDarkModeToggled(DarkModeToggled event, Emitter<ThemeState> emit) {
    emit(
      state.copyWith(mode: event.enabled ? ThemeMode.dark : ThemeMode.light),
    );
  }
}
