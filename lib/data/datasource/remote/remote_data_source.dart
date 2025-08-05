
import 'package:news_flutter/data/models/article_model.dart';

abstract class NewsRemoteDataSource {
  Future<List<Article>> getTopHeadlines();
}