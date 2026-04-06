import 'package:freezed_annotation/freezed_annotation.dart';

part 'example_feature_data.freezed.dart';

part 'example_feature_data.g.dart';

@freezed
abstract class GithubRepositoryData with _$GithubRepositoryData {
  const factory GithubRepositoryData({
    @JsonKey(name: 'full_name') required String fullName,
    @JsonKey(name: 'stargazers_count') required int starCount,
  }) = _GithubRepositoryData;

  const GithubRepositoryData._();

  factory GithubRepositoryData.fromJson(Map<String, Object?> json) =>
      _$GithubRepositoryDataFromJson(json);
}

@freezed
abstract class GithubRestApiResponse with _$GithubRestApiResponse {
  const factory GithubRestApiResponse({required List<GithubRepositoryData> items}) =
      _GithubRestApiResponse;

  factory GithubRestApiResponse.fromJson(Map<String, dynamic> json) =>
      _$GithubRestApiResponseFromJson(json);
}
