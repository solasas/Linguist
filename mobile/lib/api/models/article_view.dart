// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'preload_word.dart';
import 'sentence_view.dart';
import 'source_view.dart';

part 'article_view.freezed.dart';
part 'article_view.g.dart';

@Freezed()
abstract class ArticleView with _$ArticleView {
  const factory ArticleView({
    int? id,
    String? title,
    String? url,
    String? language,
    SourceView? source,
    DateTime? publishedAt,
    String? cefrEstimate,
    int? readingMinutes,
    List<SentenceView>? sentences,
    List<PreloadWord>? preload,
  }) = _ArticleView;
  
  factory ArticleView.fromJson(Map<String, Object?> json) => _$ArticleViewFromJson(json);
}
