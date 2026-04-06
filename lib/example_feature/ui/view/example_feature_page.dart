import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:sample_app/app/app.dart';
import 'package:sample_app/app/ui/breakpoints.dart';
import 'package:sample_app/example_feature/example_feature.dart';
import 'package:sample_app/example_feature/ui/cubit/example_feature_cubit.dart';

class ExampleFeaturePage extends StatefulWidget {
  const ExampleFeaturePage({super.key});

  static const routeName = 'example_feature';

  @override
  State<ExampleFeaturePage> createState() => _ExampleFeaturePageState();
}

class _ExampleFeaturePageState extends State<ExampleFeaturePage> {
  final bloc = getIt<ExampleFeatureCubit>();

  @override
  void initState() {
    super.initState();
    bloc.load();
  }

  int _getCrossAxisCount(BuildContext context) {
    if (Breakpoints.isSmall(context)) {
      return 1;
    } else if (Breakpoints.isMedium(context)) {
      return 2;
    } else {
      return 3;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Example Feature Grid')),
      body: BlocBuilder<ExampleFeatureCubit, ExampleFeatureState>(
        bloc: bloc,
        builder: (context, state) {
          return switch (state) {
            ExampleFeatureStateLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            ExampleFeatureStateSuccess(:final items) => SafeArea(
              child: GridView.builder(
                padding: const EdgeInsets.all(16.0),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _getCrossAxisCount(context),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 16 / 9,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ExampleItemCard(item: item);
                },
              ),
            ),
            ExampleFeatureStateError() => const Center(
              child: Text('Error loading items'),
            ),
          };
        },
      ),
    );
  }
}

class ExampleItemCard extends StatelessWidget {
  const ExampleItemCard({required this.item, super.key});

  final ExampleItem item;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            item.image,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const ContainerErrorSilhouette(),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Gap(4),
                  Text(
                    item.description,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.white),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ContainerErrorSilhouette extends StatelessWidget {
  const ContainerErrorSilhouette({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.grey.shade300,
      child: const Center(child: Icon(Icons.broken_image, color: Colors.grey, size: 48)),
    );
  }
}
