
import '../../data/models/article_model.dart';

abstract class NewsRepo {
  Future<List<Article>> getTopHeadlines();
}