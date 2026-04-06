import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:sample_app/app/logging/app_bloc_observer.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  await runZonedGuarded(
    () async {
      // Add cross-flavor configurations here

      SentryWidgetsFlutterBinding.ensureInitialized();
      // Initializing this here, as opposed to doing it as a regular dependency,
      // as we want access to app logs as soon as possible.
      Bloc.observer = const AppBlocObserver();

      runApp(await builder());
    },
    (exception, stackTrace) async {
      await Sentry.captureException(exception, stackTrace: stackTrace);
    },
    zoneSpecification: ZoneSpecification(
      print: (self, parent, zone, line) {
        // Suppressing prints in release builds
        if (kDebugMode) {
          parent.print(zone, line);
        }
      },
    ),
  );
}
