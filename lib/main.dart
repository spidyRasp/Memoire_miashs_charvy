import 'package:material_ui/material_ui.dart';
import 'package:ades/pages/accessibilite_page.dart';
import 'package:ades/pages/menu_page.dart';
import 'package:ades/pages/ressource_page.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import 'package:ades/controller/answers_store_controller.dart';
import 'package:ades/controller/accessibilite_controller.dart';
import 'package:ades/controller/perso_question2_controller.dart';
import 'package:ades/controller/perso_question3_controller.dart';
import 'package:ades/controller/perso_question_controller.dart';
import 'package:ades/controller/user_selection_controller.dart';
import 'package:ades/data/app_themes.dart';

import 'package:ades/pages/accueil_page.dart';
import 'package:ades/pages/first_screen.dart';
import 'package:ades/pages/choix_evaluation_page.dart';
import 'package:ades/pages/perso_question2.dart';
import 'package:ades/pages/perso_question3.dart';
import 'package:ades/pages/results_flow_page.dart';
import 'package:ades/pages/thematique_page.dart';
import 'package:ades/pages/perso_question.dart';
import 'package:ades/pages/thematique_questions_page.dart';

import 'package:ades/widgets/app_layout.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(
    UserSelectionController(),
    permanent: true,
  );

  Get.put(
    AnswersStoreController(),
    permanent: true,
  );

  // Charge réglages accessibilité déjà sauvegardés
  final accessibilite = await AccessibiliteController.charger();
  Get.put(accessibilite, permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final accessibilite = Get.find<AccessibiliteController>();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => TypeEvController(),
        ),
        ChangeNotifierProvider(
          create: (_) => TypeLieuController(),
        ),
        ChangeNotifierProvider(
          create: (_) => TypeHandiController(),
        ),
      ],
      // Obx : reconstruit tout le MaterialApp quand le mode ou le zoom
      // change. La pile de navigation n'est pas perdue pour autant,
      // car GetMaterialApp garde le même Navigator en interne.
      child: Obx(() {
        // On lit ici les deux réglages : c'est ce qui permet à Obx
        // de savoir quand reconstruire (sinon GetX lève une erreur).
        final zoom = accessibilite.zoomTexte.value;
        final mode = accessibilite.mode.value;

        return GetMaterialApp(
          debugShowCheckedModeBanner: false,

          localizationsDelegates: GlobalMaterialLocalizations.delegates,

          // Langue de l'appli : le lecteur d'écran lit le texte avec une
          // voix française, quelle que soit la langue du téléphone.
          locale: const Locale('fr'),
          supportedLocales: const [Locale('fr')],

          // Applique le zoom et le thème choisis à toute l'app.
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);
            // On MULTIPLIE le zoom de l'appli par la taille de police
            // choisie dans les réglages du téléphone, au lieu de la
            // remplacer : les deux réglages se cumulent.
            final tailleSysteme = mediaQuery.textScaler.scale(1.0);
            return MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: TextScaler.linear(tailleSysteme * zoom),
              ),
              child: Theme(
                data: themePour(mode),
                child: child!,
              ),
            );
          },

          // Première page
          initialRoute: '/intro',

          routes: {
            '/intro': (context) => const FirstScreen(),
            '/accueil': (context) => const AppLayout(
                  child: AccueilPage(),
                ),
            '/accessibilite': (context) => const AppLayout(
                  child: AccessibilitePage(),
                ),
            '/menu': (context) => const AppLayout(
                  child: MenuPage(),
                ),
            '/choix-evaluation': (context) => const AppLayout(
                  child: ChoixEvaluationPage(),
                ),
            '/theme': (context) => AppLayout(
                  child: ThematiquePage(),
                ),
            '/questions': (context) => AppLayout(
                  child: ThematiqueQuestionsPage(),
                ),
            '/resultats': (context) => AppLayout(
                  child: ResultsFlowPage(),
                ),
            '/ressources': (context) => AppLayout(
                  child: RessourcePage(),
                ),
            '/perso1': (context) => AppLayout(
                  child: TypeEvPage(),
                ),
            '/perso2': (context) => AppLayout(
                  child: TypeLieuPage(),
                ),
            '/perso3': (context) => AppLayout(
                  child: TypeHandiPage(),
                ),
          },
        );
      }),
    );
  }
}
