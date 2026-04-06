import 'package:sample_app/app/app.dart';
//import 'package:sample_app/app/configurations/firebase/firebase_options_development.dart';
import 'package:sample_app/bootstrap.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

Future<void> main() async {
  await bootstrap(() async {
    await const DevelopmentServiceLocator().setup();
    return SentryWidget(child: const App());
  });
}
