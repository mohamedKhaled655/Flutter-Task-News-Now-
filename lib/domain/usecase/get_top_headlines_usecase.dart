
import 'package:news_flutter/data/models/article_model.dart';
import 'package:news_flutter/domain/repo/news_repo.dart';

class GetTopHeadlinesUsecase {
  final NewsRepo repo;

  GetTopHeadlinesUsecase(this.repo);

  Future<List<Article>> call(){
    return repo.getTopHeadlines();
  }
}