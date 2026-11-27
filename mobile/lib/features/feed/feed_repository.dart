import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../api/export.dart';
import '../../core/api_client.dart';
import 'feed_article.dart';

const feedPageSize = 20;

abstract class FeedRepository {
  /// page is 0-based.
  Future<FeedPageResult> page({required String language, required int page, int limit = feedPageSize});
}

class ApiFeedRepository implements FeedRepository {
  ApiFeedRepository(this._dio);

  final Dio _dio;

  @override
  Future<FeedPageResult> page({required String language, required int page, int limit = feedPageSize}) =>
      apiCall(() async {
        final response = await _dio.get<Map<String, dynamic>>('/api/feed',
            queryParameters: {'lang': language, 'limit': limit, 'page': page});
        final feed = FeedPage.fromJson(response.data!);
        return FeedPageResult(
          articles: [for (final item in feed.items ?? const <FeedItem>[]) ?FeedArticle.fromApi(item)],
          hasMore: feed.hasMore ?? false,
        );
      });
}

final feedRepositoryProvider = Provider<FeedRepository>((ref) => ApiFeedRepository(ref.watch(dioProvider)));
