import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logging/logging.dart';
import 'package:sample_app/example_feature/data/models/example_feature_data.dart';
import 'package:sample_app/example_feature/data/repositories/example_feature_repository.dart';
import 'package:sample_app/example_feature/example_feature.dart';

part 'example_feature_cubit.freezed.dart';

class ExampleFeatureCubit extends Cubit<ExampleFeatureState> {
  ExampleFeatureCubit({required this.exampleFeatureRepository})
    : super(const ExampleFeatureState.loading());

  static final log = Logger('ExampleFeatureCubit');

  @visibleForTesting
  final ExampleFeatureRepository exampleFeatureRepository;

  Future<void> load() async {
    try {
      emit(const ExampleFeatureState.loading());
      final mostStarredRepos = await exampleFeatureRepository.getExampleItems();
      emit(ExampleFeatureState.success(items: mostStarredRepos));
    } catch (error, stacktrace) {
      log.severe('Error while trying to load ExampleFeatureCubit', error, stacktrace);
      emit(const ExampleFeatureState.error());
    }
  }
}

@freezed
sealed class ExampleFeatureState with _$ExampleFeatureState {
  const factory ExampleFeatureState.loading() = ExampleFeatureStateLoading;

  const factory ExampleFeatureState.success({required List<ExampleItem> items}) =
      ExampleFeatureStateSuccess;

  const factory ExampleFeatureState.error() = ExampleFeatureStateError;
}
