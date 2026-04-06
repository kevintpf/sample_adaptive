import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:sentry_logging/sentry_logging.dart';

class SentryRepository {
  SentryRepository._();

  final _logger = Logger('SentryRepository');

  /// Initializes Sentry with the provided configuration.
  ///
  /// **NOTE:** Must be called after `WidgetsFlutterBinding.ensureInitialized();`
  static Future<SentryRepository> create({
    required String sentryDsn,
    required String environment,
  }) async {
    // Initialize Sentry SDK

    await SentryFlutter.init((options) {
      // TODO(init): Configure Sentry options based on your project requirements.
      // Adjust sample rates, replay settings, and other options as needed.
      options
        ..dsn = sentryDsn
        ..markAutomaticallyCollectedErrorsAsFatal = false
        ..tracesSampleRate = .1
        ..environment = environment
        ..replay.onErrorSampleRate = .1
        ..replay.sessionSampleRate = .1;
      _configureSessionReplayPrivacy(options);

      // TODO(init): Configure beforeSend callback based on your project requirements.
      // This template shows example handling for Dio exceptions, but you should
      // customize this logic for your specific error handling needs.
      options
        ..beforeSend = ((SentryEvent event, Hint? hint) {
          final throwableEvent = event.throwable;
          final SentryEvent eventCopy = event;
          if (throwableEvent is DioExceptionType) {
            switch (throwableEvent) {
              case DioExceptionType.connectionTimeout:
              case DioExceptionType.connectionError:
                eventCopy.level = SentryLevel.info;
              default:
                break;
            }
          }
          return kDebugMode ? null : eventCopy;
        })
        ..addIntegration(LoggingIntegration());
    });
    
    // TODO(init): If you have an AuthenticationRepository setup, add a reference to it to this repository,
    // and subscribe to any user updates in your app (E.g. if user is null after logging out), and then
    // use setUser and clearUser to setup/clear the users from Sentry accordingly. The listener
    // should be registered as part of this `create` method.
    return SentryRepository._();
  }

  // TODO(init): Use or delete. If you use, remove the "ignore"
  // ignore: unused_element
  Future<void> setUser({required String? userId, String? email, String? name}) async {
    try {
      await Sentry.configureScope(
        (scope) => scope.setUser(SentryUser(id: userId, email: email, name: name)),
      );
      _logger.info('Sentry user set: $userId');
    } catch (error, stackTrace) {
      _logger.severe('Failed to set Sentry user', error, stackTrace);
    }
  }

  // TODO(init): Use or delete. If you use, remove the "ignore"
  // ignore: unused_element
  Future<void> clearUser() async {
    try {
      await Sentry.configureScope((scope) => scope.setUser(null));
      _logger.info('Sentry user cleared');
    } catch (error, stackTrace) {
      _logger.severe('Failed to clear Sentry user', error, stackTrace);
    }
  }


  static void _configureSessionReplayPrivacy(SentryFlutterOptions options) {
    options.privacy
      ..maskAllText = false
      ..maskAllImages = false
      ..maskAssetImages = false;

    // NOTE: The explicit widget-level masking that used to live here was removed
    // to centralize masking behavior elsewhere (or because it caused over-masking
    // in automated UI snapshots). Keep the rationale and the original snippet
    // here for reference so future maintainers can reintroduce it if needed.
    //
    // Removed snippet (kept for documentation):
    /*
    // Conditionally mask TextFormField based on labelText
    options.privacy.maskCallback<TextFormField>((_, widget) {
      final labelText = widget.labelText?.toLowerCase() ?? '';
      final hintText = widget.hintText?.toLowerCase() ?? '';

      // Mask if labelText, hintText, or key indicates sensitive content
      if (_isSensitiveText(labelText) || _isSensitiveText(hintText)) {
        return SentryMaskingDecision.mask;
      }
      return SentryMaskingDecision.continueProcessing;
    });
    */
  }
}
