import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'configurations.freezed.dart';

@freezed
sealed class BuildConfigurations with _$BuildConfigurations {
  const factory BuildConfigurations({
    required String baseUrl,
    required String graphQlUrl,
    required Environment environment,
    required String oneSignalAppId,
  }) = _BuildConfigurations;
}

enum Environment { development, staging, production }
