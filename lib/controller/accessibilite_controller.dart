import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ModeAffichage { normal, sombre, contrasteEleve }

const double _zoomMin = 0.8;
const double _zoomMax = 1.6;
const double _zoomPas = 0.1;
const double _zoomParDefaut = 1.0;

const _cleMode = 'accessibilite_mode';
const _cleZoom = 'accessibilite_zoom';

// Réglages d'accessibilité de l'utilisateur (mode d'affichage et niveau de zoom du texte)
class AccessibiliteController extends GetxController {
  final Rx<ModeAffichage> mode = ModeAffichage.normal.obs;
  final RxDouble zoomTexte = _zoomParDefaut.obs;

  static Future<AccessibiliteController> charger() async {
    final prefs = await SharedPreferences.getInstance();
    final controller = AccessibiliteController();

    final modeSauvegarde = prefs.getString(_cleMode);
    if (modeSauvegarde != null) {
      controller.mode.value = ModeAffichage.values.firstWhere(
        (m) => m.name == modeSauvegarde,
        orElse: () => ModeAffichage.normal,
      );
    }

    final zoomSauvegarde = prefs.getDouble(_cleZoom);
    if (zoomSauvegarde != null) {
      controller.zoomTexte.value = zoomSauvegarde;
    }

    return controller;
  }

  Future<void> changerMode(ModeAffichage nouveauMode) async {
    mode.value = nouveauMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cleMode, nouveauMode.name);
  }

  Future<void> zoomerPlus() async {
    await _changerZoom(zoomTexte.value + _zoomPas);
  }

  Future<void> zoomerMoins() async {
    await _changerZoom(zoomTexte.value - _zoomPas);
  }

  Future<void> reinitialiserZoom() async {
    await _changerZoom(_zoomParDefaut);
  }

  Future<void> _changerZoom(double valeur) async {
    zoomTexte.value = valeur.clamp(_zoomMin, _zoomMax);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_cleZoom, zoomTexte.value);
  }

  bool get peutZoomerPlus => zoomTexte.value < _zoomMax;
  bool get peutZoomerMoins => zoomTexte.value > _zoomMin;
}
