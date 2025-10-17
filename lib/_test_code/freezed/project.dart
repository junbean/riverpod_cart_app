
import 'package:freezed_annotation/freezed_annotation.dart';

part 'project.freezed.dart';

@freezed
class Project with _$Project {
  factory Project({
    required int id,
    required String name,
    required String description,
  }) = _Project;
}