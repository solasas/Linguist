// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'word_tap.dart';

part 'reading_request.freezed.dart';
part 'reading_request.g.dart';

@Freezed()
abstract class ReadingRequest with _$ReadingRequest {
  const factory ReadingRequest({
    required List<int> seenSentenceIds,
    required List<WordTap> taps,
  }) = _ReadingRequest;
  
  factory ReadingRequest.fromJson(Map<String, Object?> json) => _$ReadingRequestFromJson(json);
}
