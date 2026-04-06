import 'package:freezed_annotation/freezed_annotation.dart';

part 'example_item.freezed.dart';
part 'example_item.g.dart';

@freezed
abstract class ExampleItem with _$ExampleItem {
  const factory ExampleItem({
    required String id,
    required String image,
    required String title,
    required String description,
  }) = _ExampleItem;

  factory ExampleItem.fromJson(Map<String, Object?> json) => _$ExampleItemFromJson(json);
}
