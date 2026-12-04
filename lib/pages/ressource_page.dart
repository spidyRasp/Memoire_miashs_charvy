import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:ades/controller/accessibilite_controller.dart';
import 'package:ades/controller/ressource_controller.dart';
import 'package:material_ui/material_ui.dart';

// titre page
const String titreRessources =
    "Plus de références sur l'accessibilité culturelle des évènements";

class RessourcePage extends StatefulWidget {
  const RessourcePage({super.key});

  @override
  State<RessourcePage> createState() => _RessourcePageState();
}

class _RessourcePageState extends State<RessourcePage> {
  final ScrollController _scrollController = ScrollController();

  final RessourceController _ressourceController =
      Get.put(RessourceController());

  final AccessibiliteController accessibilite =
      Get.find<AccessibiliteController>();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _ouvrirLien(String url) async {
    bool ouvert = false;

    final uri = Uri.tryParse(url);
    if (uri != null) {
      try {
        ouvert = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      } catch (_) {
        ouvert = false;
      }
    }

    if (!ouvert && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Impossible d'ouvrir ce lien.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Obx : reconstruit juste ce qu'il faut quand le mode change.
    return Obx(() {
      late Color couleurFond; //            fond de la page
      late Color couleurBande; //           bande du haut
      late Color couleurTexteSurBande; //   "Handi'App" dans la bande
      late String cheminLogo; //            logo dans la bande
      late Color couleurTitre; //           titre sous la bande
      late Color couleurPuce; //            les puces "•"
      late Color couleurLien; //            le texte des liens
      late Color couleurTexte; //           texte courant (page vide)
      late Color couleurSpinner; //         roue de chargement
      late Color couleurScrollbar; //       barre de défilement

      switch (accessibilite.mode.value) {
        case ModeAffichage.normal:
          couleurFond = const Color(0xFFFFFFFF);
          couleurBande = const Color(0xFF204AAE);
          couleurTexteSurBande = const Color(0xFFFFFFFF);
          cheminLogo = 'assets/logo_blanc.png';
          couleurTitre = const Color(0xFF204AAE);
          couleurPuce = const Color(0xFF000000);
          couleurLien = const Color(0xFF204AAE);
          couleurTexte = const Color(0xFF000000);
          couleurSpinner = const Color(0xFF204AAE);
          couleurScrollbar = const Color(0xFF204AAE);
          break;

        case ModeAffichage.sombre:
          couleurFond = const Color(0xFF204AAE);
          couleurBande = const Color(0xFFFFFFFF);
          couleurTexteSurBande = const Color(0xFF204AAE);
          cheminLogo = 'assets/logo.png';
          couleurTitre = const Color(0xFFFFFFFF);
          couleurPuce = const Color(0xFFFFFFFF);
          couleurLien = const Color(0xFFFFFFFF);
          couleurTexte = const Color(0xFFFFFFFF);
          couleurSpinner = const Color(0xFFFFFFFF);
          couleurScrollbar = const Color(0xFFFFFFFF);
          break;

        case ModeAffichage.contrasteEleve:
          couleurFond = const Color(0xFF000000);
          couleurBande = const Color(0xFF000000);
          couleurTexteSurBande = const Color(0xFFFFFFFF);
          cheminLogo = 'assets/logo_blanc.png';
          couleurTitre = const Color(0xFFFFFFFF);
          couleurPuce = const Color(0xFFFFFFFF);
          couleurLien = const Color(0xFFDDD473);
          couleurTexte = const Color(0xFFFFFFFF);
          couleurSpinner = const Color(0xFFFFFFFF);
          couleurScrollbar = const Color(0xFFFFFFFF);
          break;
      }

      return Semantics(
          scopesRoute: true,
          namesRoute: true,
          explicitChildNodes: true,
          label: "Ressources",
          child: Scaffold(
            backgroundColor: couleurFond,
            body: SafeArea(
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                    PointerDeviceKind.trackpad,
                  },
                ),
                child: RawScrollbar(
                  controller: _scrollController,
                  thumbColor: couleurScrollbar,
                  thumbVisibility: true,
                  thickness: 8,
                  radius: const Radius.circular(10),
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // bande
                        Container(
                          width: double.infinity,
                          constraints: const BoxConstraints(minHeight: 100),
                          decoration: BoxDecoration(
                            color: couleurBande,
                            borderRadius: const BorderRadius.only(
                              bottomRight: Radius.circular(50),
                              bottomLeft: Radius.circular(50),
                            ),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(
                                  cheminLogo,
                                  height: 100,
                                  fit: BoxFit.contain,
                                  excludeFromSemantics: true,
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                    child: Semantics(
                                        header: true,
                                        child: Text(
                                          "Handi'App",
                                          style: TextStyle(
                                            color: couleurTexteSurBande,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ))),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        // titre
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Semantics(
                              header: true,
                              child: Text(
                                titreRessources,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: couleurTitre,
                                  fontSize: 26,
                                  fontWeight: FontWeight.normal,
                                  height: 1.3,
                                ),
                              )),
                        ),

                        const SizedBox(height: 30),

                        // liste ressources
                        GetBuilder<RessourceController>(
                          builder: (_) {
                            if (_ressourceController.isLoading) {
                              return Padding(
                                padding: const EdgeInsets.all(24),
                                child: CircularProgressIndicator(
                                  semanticsLabel: 'Chargement en cours',
                                  color: couleurSpinner,
                                ),
                              );
                            }

                            if (_ressourceController.ressource.isEmpty) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 24),
                                child: Text(
                                  "Aucune ressource pour le moment.",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: couleurTexte,
                                    fontSize: 18,
                                  ),
                                ),
                              );
                            }

                            return SizedBox(
                              width: double.infinity,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _ressourceController.ressource
                                      .map(
                                        (r) => Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 16),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              ExcludeSemantics(
                                                  child: Text(
                                                "•",
                                                style: TextStyle(
                                                  color: couleurPuce,
                                                  fontSize: 18,
                                                  height: 1.3,
                                                ),
                                              )),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Semantics(
                                                    link: true,
                                                    label: r.texte,
                                                    hint:
                                                        "S'ouvre dans le navigateur",
                                                    onTap: () =>
                                                        _ouvrirLien(r.lien),
                                                    excludeSemantics: true,
                                                    child: InkWell(
                                                      onTap: () =>
                                                          _ouvrirLien(r.lien),
                                                      child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  vertical: 12),
                                                          child: Text(
                                                            r.texte,
                                                            style: TextStyle(
                                                              color:
                                                                  couleurLien,
                                                              fontSize: 18,
                                                              height: 1.3,
                                                              decoration:
                                                                  TextDecoration
                                                                      .underline,
                                                              decorationColor:
                                                                  couleurLien,
                                                            ),
                                                          )),
                                                    )),
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ));
    });
  }
}
