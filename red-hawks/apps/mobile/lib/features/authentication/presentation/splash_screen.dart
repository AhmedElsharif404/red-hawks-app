import 'package:material_ui/material_ui.dart';

import '../../../shared/presentation/red_hawks_brand.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
    body: SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            RedHawksBrand(),
            SizedBox(height: 28),
            CircularProgressIndicator(),
          ],
        ),
      ),
    ),
  );
}
