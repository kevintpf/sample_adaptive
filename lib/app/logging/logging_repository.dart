import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

class LoggingRepository {
  LoggingRepository._();

  /// Initializes both datadog and sentry. Also attaches log listeners.
  ///
  /// **NOTE:** Must be called after ` WidgetsFlutterBinding.ensureInitialized();`
  static Future<LoggingRepository> create() async {
    const environment = appFlavor;
    if (environment == null) {
      throw ArgumentError.notNull('appFlavor');
    }
    _attachLoggers();
    // TODO(init): If you have an AuthenticationRepository setup, add a reference to it to this repository,
    // and subscribe to any user updates in your app (E.g. if user is null after logging out), and then
    // use _setUser and _clearUser to setup/clear the users from the logging clients accordingly. The listener
    // should be registered as part of this `create` method.
    return LoggingRepository._();
  }
}

void _attachLoggers() {
  Logger.root.onRecord.listen((record) {
    if (record.loggerName == 'GoRouter') {
      return;
    }

    final String message;
    final messageHeader = '${record.level.name}: ${record.loggerName} : ${record.time}: ${record.message}';
    if (record.level < Level.SEVERE) {
      message = messageHeader;
      Sentry.logger.info(message);
    } else {
      message = '$messageHeader : ${record.error} : ${record.stackTrace}';
      Sentry.logger.error(message);
    }

    if (kDebugMode) {
      print(message);
    }
  });
}
