import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:sample_app/app/app.dart';
import 'package:sample_app/app/logging/sentry_repository.dart';
import 'package:sample_app/example_feature/data/data_sources/example_feature_remote_data_source.dart';
import 'package:sample_app/example_feature/data/repositories/example_feature_repository.dart';
import 'package:sample_app/example_feature/ui/cubit/example_feature_cubit.dart';
import 'package:secure_local_storage/secure_local_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

sealed class ServiceLocator {
  const ServiceLocator();

  BuildConfigurations get buildConfigurations;
  @mustCallSuper
  Future<void> setup();
}

class ProductionServiceLocator extends ServiceLocator {
  const ProductionServiceLocator();

  @override
  BuildConfigurations get buildConfigurations {
    // TODO(init): Update this with your own values.
    return const BuildConfigurations(
      baseUrl: 'https://base.url.com',
      graphQlUrl: 'https://base.url.com/server-graphql',
      environment: Environment.production,
      oneSignalAppId: 'aaaaaa',
    );
  }

  @override
  Future<void> setup() async {
    const packageName = 'com.theprojectfactory.com';
    // TODO(init): Add this line once Firebase has been configured:
    // There are other references to Firebase in this file, look for them too.
    //await Firebase.initializeApp(options: firebaseOptions);

    // Setup logging
    final loggingRepository = await LoggingRepository.create();
    final sentryRepository = await SentryRepository.create(
      sentryDsn:
          'https://b2c573fdeeab3509f8509c8b1cdb91b6@o4506075048771584.ingest.us.sentry.io/4506075050868736',
      environment: buildConfigurations.environment.name,
    );

    getIt
      ..registerSingleton(loggingRepository)
      ..registerSingleton(sentryRepository);

    // Setup secure storage
    getIt.registerSingleton(
      const FlutterSecureStorage(
        aOptions: AndroidOptions(
          sharedPreferencesName: 'ring.mp3',
          preferencesKeyPrefix: packageName,
        ),
        iOptions: IOSOptions(
          accountName: packageName,
          accessibility: KeychainAccessibility.first_unlock_this_device,
        ),
      ),
    );

    final sharedPreferences = await SharedPreferences.getInstance();
    getIt.registerSingleton(sharedPreferences);

    final secureStorageCreateResult = await SecureLocalStorage.create(
      secureStorage: getIt(),
      sharedPreferences: getIt(),
    );
    if (secureStorageCreateResult.$2 case final error?) {
      throw error;
    }

    // TODO(init): Add these lines after you are ready too add the Forced Updated module:
    //final firebaseRemoteConfig = FirebaseRemoteConfig.instance;
    //await firebaseRemoteConfig.setConfigSettings(
    //  RemoteConfigSettings(
    //    fetchTimeout: const Duration(minutes: 1),
    //    minimumFetchInterval: const Duration(hours: 1),
    //  ),
    //);

    // The forced updates package will register these dependencies internally if
    // They are not already registered. So we need to register them here first.
    getIt
      //..registerSingleton(firebaseRemoteConfig)
      ..registerSingleton(buildConfigurations)
      ..registerSingleton(createDio());

    //final mpfForcedUpdates = await MpfForcedUpdates.create(
    //  iosAppId: buildConfigurations.iosAppId,
    //  firebaseRemoteConfig: firebaseRemoteConfig,
    //);

    getIt
      //..registerSingleton(FirebaseAuth.instance) // TODO(init): Same
      ..registerSingleton(secureStorageCreateResult.$1)
      //..registerSingleton(mpfForcedUpdates) // TODO(init): Same
      //..registerSingleton(
      //  ForcedUpdatesRepository(firebaseRemoteConfig: getIt(), mpfForcedUpdates: getIt()),
      //) // TODO(init): Same
      //..registerSingleton(createGraphQLClient(firebaseAuth: getIt()))
      ..registerSingleton(ExampleFeatureRemoteDataSource(getIt()))
      ..registerSingleton(
        ExampleFeatureRepository(exampleFeatureRemoteDataSource: getIt()),
      )
      ..registerSingleton(ExampleFeatureCubit(exampleFeatureRepository: getIt()));
  }

  // TODO(init): Remove this code if your project doesn't use GraphQL:
  // GraphQLClient createGraphQLClient({required FirebaseAuth firebaseAuth}) {
  //   final authLink = createAuthLink(firebaseAuth);
  //   final link = authLink.concat(HttpLink(buildConfigurations.graphQlUrl));

  //   return GraphQLClient(
  //     link: link,
  //     cache: GraphQLCache(),
  //     queryRequestTimeout: const Duration(minutes: 1),
  //     defaultPolicies: DefaultPolicies(query: Policies(fetch: FetchPolicy.noCache)),
  //   );
  // }

  Dio createDio() {
    const timeout = Duration(seconds: 45);

    return Dio(
      BaseOptions(
        baseUrl: buildConfigurations.baseUrl,
        connectTimeout: timeout,
        receiveTimeout: timeout,
      ),
    );
  }
}

class StagingServiceLocator extends ProductionServiceLocator {
  const StagingServiceLocator();

  @override
  BuildConfigurations get buildConfigurations {
    // TODO(init): Update this with your own values.
    return const BuildConfigurations(
      baseUrl: 'https://base.url.stg.com',
      graphQlUrl: 'https://base.url.stg.com/server-graphql',
      environment: Environment.staging,
      oneSignalAppId: 'bbbbbbb',
    );
  }
}

class DevelopmentServiceLocator extends ProductionServiceLocator {
  const DevelopmentServiceLocator();

  @override
  BuildConfigurations get buildConfigurations {
    // TODO(init): Update this with your own values.
    return const BuildConfigurations(
      baseUrl: 'https://base.url.dev.com',
      graphQlUrl: 'https://base.url.dev.com/server-graphql',
      environment: Environment.development,
      oneSignalAppId: 'ccccccc',
    );
  }
}
