// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArticleView _$ArticleViewFromJson(Map<String, dynamic> json) => _ArticleView(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String?,
  url: json['url'] as String?,
  language: json['language'] as String?,
  source: json['source'] == null
      ? null
      : SourceView.fromJson(json['source'] as Map<String, dynamic>),
  publishedAt: json['publishedAt'] == null
      ? null
      : DateTime.parse(json['publishedAt'] as String),
  cefrEstimate: json['cefrEstimate'] as String?,
  readingMinutes: (json['readingMinutes'] as num?)?.toInt(),
  sentences: (json['sentences'] as List<dynamic>?)
      ?.map((e) => SentenceView.fromJson(e as Map<String, dynamic>))
      .toList(),
  preload: (json['preload'] as List<dynamic>?)
      ?.map((e) => PreloadWord.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ArticleViewToJson(_ArticleView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'url': instance.url,
      'language': instance.language,
      'source': instance.source,
      'publishedAt': instance.publishedAt?.toIso8601String(),
      'cefrEstimate': instance.cefrEstimate,
      'readingMinutes': instance.readingMinutes,
      'sentences': instance.sentences,
      'preload': instance.preload,
    };
