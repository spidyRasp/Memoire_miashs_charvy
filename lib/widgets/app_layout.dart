import 'package:material_ui/material_ui.dart';
import 'app_footer.dart';

class AppLayout extends StatelessWidget {
  final Widget child;

  const AppLayout({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: child,
          ),
          const AppFooter(),
        ],
      ),
    );
  }
}
