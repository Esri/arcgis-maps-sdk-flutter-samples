//
// Copyright 2024 Esri
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//   https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//

import 'package:material_ui/material_ui.dart';

const _lightBrandColor = Color(0xFF7938B6);
const _darkBrandColor = Color(0xFF8F53CA);

// Light Theme Color Scheme
final lightColorScheme = ColorScheme.fromSeed(
  seedColor: _lightBrandColor,
  primary: _lightBrandColor,
  onPrimary: Colors.white,
);

// Dark Theme Color Scheme with softer surfaces.
final darkColorScheme = ColorScheme.fromSeed(
  seedColor: _darkBrandColor,
  brightness: .dark,
  // Surfaces for Material-style soft dark tones.
  surface: const Color(0xFF2C2C2E),
  surfaceContainerLowest: const Color(0xFF1C1C1E),
  surfaceContainerLow: const Color(0xFF232326),
  surfaceContainer: const Color(0xFF2C2C2E),
  surfaceContainerHigh: const Color(0xFF36363A),
  surfaceContainerHighest: const Color(0xFF42424A),
);

// This shared builder ensures light and dark themes stay in sync.
ThemeData _buildTheme(ColorScheme colorScheme, Color brandColor) {
  return ThemeData(
    brightness: colorScheme.brightness,
    colorScheme: colorScheme,

    scaffoldBackgroundColor: colorScheme.surface,

    dividerTheme: DividerThemeData(
      color: colorScheme.onSurface.withValues(alpha: 0.8),
    ),

    // Keep the app bar brand color consistent across modes.
    appBarTheme: const AppBarTheme(
      backgroundColor: _lightBrandColor,
      foregroundColor: Colors.white,
    ),

    // Use the brand color for controls while keeping the
    // generated primary tone for text style controls.
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: brandColor,
        foregroundColor: Colors.white,
        overlayColor: Colors.black,
        disabledBackgroundColor: colorScheme.onInverseSurface.withValues(
          alpha: 0.5,
        ),
        disabledForegroundColor: colorScheme.onSurface.withValues(alpha: 0.65),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: brandColor,
        foregroundColor: Colors.white,
        overlayColor: Colors.black,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colorScheme.primary,
        overlayColor: colorScheme.primary.withValues(alpha: 0.12),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.primary,
        side: BorderSide(color: colorScheme.primary),
        overlayColor: colorScheme.primary.withValues(alpha: 0.12),
      ),
    ),

    // Floating Action Button theme.
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: brandColor,
      foregroundColor: Colors.white,
      hoverColor: Colors.black.withValues(alpha: 0.08),
      focusColor: Colors.black.withValues(alpha: 0.1),
      splashColor: Colors.black.withValues(alpha: 0.1),
    ),

    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return null;
        return states.contains(WidgetState.selected)
            ? colorScheme.primary
            : null;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return null;
        return states.contains(WidgetState.selected)
            ? colorScheme.primary
            : null;
      }),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected) ? colorScheme.primary : null,
      ),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.selected) ? colorScheme.primary : null,
      ),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: colorScheme.primary,
      thumbColor: colorScheme.primary,
      overlayColor: colorScheme.primary.withValues(alpha: 0.12),
    ),

    // Icon theme for dropdown arrows and other icons.
    iconTheme: IconThemeData(
      color: colorScheme.onSurface, // Light: dark grey, Dark: light grey
      size: 24,
    ),

    // Dropdown menu theme.
    dropdownMenuTheme: DropdownMenuThemeData(
      inputDecorationTheme: const InputDecorationTheme(
        outlineBorder: BorderSide(width: 0),
        border: InputBorder.none,
      ),
      menuStyle: MenuStyle(
        elevation: WidgetStateProperty.all(6),
        backgroundColor: WidgetStateProperty.all(colorScheme.surfaceContainer),
      ),
      textStyle: TextStyle(color: colorScheme.onSurface),
    ),

    // Controls DropdownButton menu appearance.
    popupMenuTheme: PopupMenuThemeData(
      color: colorScheme.surfaceContainerHigh,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: TextStyle(color: colorScheme.onSurface, fontSize: 14),
    ),

    // Text selection theme (affects dropdown selected items).
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: colorScheme.primary,
      selectionColor: colorScheme.primaryContainer,
      selectionHandleColor: colorScheme.primary,
    ),

    // Progress Indicator theme.
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: colorScheme.primary,
      linearTrackColor: colorScheme.surfaceContainerHighest,
      circularTrackColor: colorScheme.surfaceContainerHighest,
      linearMinHeight: 6,
    ),

    // Dialog theme with surface background color.
    dialogTheme: DialogThemeData(
      backgroundColor: colorScheme.surface,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    cardTheme: CardThemeData(
      color: colorScheme.surfaceContainerHigh,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

// Light theme for the sample viewer app
final sampleViewerLightTheme = _buildTheme(lightColorScheme, _lightBrandColor);

// Dark theme for the sample viewer app
final sampleViewerDarkTheme = _buildTheme(darkColorScheme, _darkBrandColor);

extension CustomTextTheme on TextTheme {
  TextStyle get customErrorStyle => const TextStyle(color: Colors.red);
}
