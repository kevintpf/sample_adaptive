import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sample_app/example_feature/example_feature.dart';

class GithubRepositoryDetailView extends StatelessWidget {
  const GithubRepositoryDetailView({
    required this.repository,
    super.key,
  });

  final GithubRepositoryData? repository;

  @override
  Widget build(BuildContext context) {
    if (repository == null) {
      return const Center(
        child: Text('Select a repository to see details'),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            repository!.fullName,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const Gap(16),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber),
              const Gap(8),
              Text(
                '${repository!.starCount} Stars',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const Gap(32),
          const Text(
            'Repository Details',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const Gap(8),
          const Text(
            'This is a sample detail view. In a real app, you would fetch more '
            'information about the repository here, such as description, '
            'owner details, and recent commits.',
          ),
        ],
      ),
    );
  }
}
