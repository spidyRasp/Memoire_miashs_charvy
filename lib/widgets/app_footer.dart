import 'package:material_ui/material_ui.dart';
import 'package:ades/controller/accessibilite_controller.dart';
import 'package:get/get.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  // ne pas empiler la page
  void _aller(BuildContext context, String route) {
    if (ModalRoute.of(context)?.settings.name == route) return;
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    final accessibilite = Get.find<AccessibiliteController>();
    final routeCourante = ModalRoute.of(context)?.settings.name;

    // Obx : reconstruit juste ce qu'il faut quand le mode change.
    return Obx(() {
      Color couleurFond;
      if (accessibilite.mode.value == ModeAffichage.contrasteEleve) {
        couleurFond = Colors.black;
      } else {
        couleurFond = const Color(0xFF204AAE);
      }

      return SafeArea(
        top: false,
        child: Container(
          width: double.infinity,
          // hauteur minimal pour le footer
          constraints: const BoxConstraints(minHeight: 75),
          decoration: BoxDecoration(
            color: couleurFond,
            border: const Border(
              top: BorderSide(
                color: Colors.white,
                width: 5,
              ),
            ),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // accueil
                Expanded(
                  child: _FooterButton(
                    icon: Icons.home_outlined,
                    label: 'Accueil',
                    courant: routeCourante == '/accueil',
                    onTap: () => _aller(context, '/accueil'),
                  ),
                ),

                // nos conseils
                Expanded(
                  child: _FooterButton(
                    icon: Icons.lightbulb_outline,
                    label: 'Nos conseils',
                    courant: routeCourante == '/resultats',
                    onTap: () => _aller(context, '/resultats'),
                  ),
                ),

                // accessibilité
                Expanded(
                  child: _FooterButton(
                    icon: Icons.accessibility_new,
                    label: 'Accessibilité',
                    courant: routeCourante == '/accessibilite',
                    onTap: () => _aller(context, '/accessibilite'),
                  ),
                ),

                // menu
                Expanded(
                  child: _FooterButton(
                    icon: Icons.menu,
                    label: 'Menu',
                    courant: routeCourante == '/menu',
                    onTap: () => _aller(context, '/menu'),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

// =======================================================
// BOUTON DU FOOTER
// =======================================================

class _FooterButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool courant;
  final VoidCallback onTap;

  const _FooterButton({
    required this.icon,
    required this.label,
    required this.courant,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color couleurFondBouton;
    Color couleurBarre;
    FontWeight graisseTexte;

    if (courant) {
      couleurFondBouton = Colors.white.withValues(alpha: 0.18);
      couleurBarre = Colors.white;
      graisseTexte = FontWeight.w700;
    } else {
      couleurFondBouton = Colors.transparent;
      couleurBarre = Colors.transparent;
      graisseTexte = FontWeight.w500;
    }

    return Semantics(
      container: true,
      button: true,
      selected: courant,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        // page courante
        color: couleurFondBouton,
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 2,
            ),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: couleurBarre,
                  width: 4,
                ),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: Colors.white,
                  size: 26,
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: graisseTexte,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
