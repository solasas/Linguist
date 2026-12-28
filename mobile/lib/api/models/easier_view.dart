// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'easier_sentence_view.dart';

part 'easier_view.freezed.dart';
part 'easier_view.g.dart';

@Freezed()
abstract class EasierView with _$EasierView {
  const factory EasierView({
    List<EasierSentenceView>? sentences,
  }) = _EasierView;
  
  factory EasierView.fromJson(Map<String, Object?> json) => _$EasierViewFromJson(json);
}
