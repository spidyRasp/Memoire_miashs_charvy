import 'package:ades/controller/accessibilite_controller.dart';
import 'package:material_ui/material_ui.dart';

final ThemeData themeNormal = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorSchemeSeed: Colors.blue,
  scaffoldBackgroundColor: Colors.white,
);

final ThemeData themeSombre = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorSchemeSeed: Colors.blue,
  scaffoldBackgroundColor: const Color(0xFF121212),
);

// Contraste élevé
final ThemeData themeContrasteEleve = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  scaffoldBackgroundColor: Colors.white,
  colorScheme: const ColorScheme.highContrastLight(
    primary: Colors.black,
    onPrimary: Colors.white,
    secondary: Colors.black,
    onSecondary: Colors.white,
    surface: Colors.white,
    onSurface: Colors.black,
  ),
  textTheme: const TextTheme().apply(
    bodyColor: Colors.black,
    displayColor: Colors.black,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      side: const BorderSide(color: Colors.black, width: 2),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.black,
      side: const BorderSide(color: Colors.black, width: 2),
    ),
  ),
  cardColor: Colors.white,
  dividerColor: Colors.black,
);

ThemeData themePour(ModeAffichage mode) {
  switch (mode) {
    case ModeAffichage.normal:
      return themeNormal;
    case ModeAffichage.sombre:
      return themeSombre;
    case ModeAffichage.contrasteEleve:
      return themeContrasteEleve;
  }
}
