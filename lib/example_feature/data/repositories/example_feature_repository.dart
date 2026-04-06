import 'package:meta/meta.dart';
import 'package:sample_app/example_feature/example_feature.dart';

class ExampleFeatureRepository {
  ExampleFeatureRepository({required this.exampleFeatureRemoteDataSource});

  @visibleForTesting
  final ExampleFeatureRemoteDataSource exampleFeatureRemoteDataSource;

  Future<List<GithubRepositoryData>> getMostStarredGithubRepos() async {
    final apiResponse = await exampleFeatureRemoteDataSource.getMostStarredGithubRepos();
    return apiResponse.items;
  }

  Future<List<ExampleItem>> getExampleItems() async {
    return List.generate(
      20,
      (index) => ExampleItem(
        id: 'id_$index',
        image:
            'https://hoanghamobile.com/tin-tuc/wp-content/uploads/2024/11/tai-hinh-nen-dep-mien-phi.jpg',
        title: 'Example Title $index',
        description: 'Example Description $index',
      ),
    );
  }
}
