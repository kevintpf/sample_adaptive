import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:sample_app/example_feature/data/models/example_feature_data.dart';

part 'example_feature_remote_data_source.g.dart';

@RestApi(baseUrl: 'https://api.github.com')
abstract class ExampleFeatureRemoteDataSource {
  factory ExampleFeatureRemoteDataSource(Dio dio, {String baseUrl}) = _ExampleFeatureRemoteDataSource;

  @GET('/search/repositories?q=stars:%3E0&sort=stars&order=desc')
  Future<GithubRestApiResponse> getMostStarredGithubRepos();
}
