
import 'package:news_flutter/data/datasource/remote/remote_data_source.dart';
import 'package:news_flutter/data/models/article_model.dart';
import 'package:news_flutter/domain/repo/news_repo.dart';

class NewsRepoImpl implements NewsRepo {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepoImpl(this.remoteDataSource);


  @override
  Future<List<Article>> getTopHeadlines() {
    return remoteDataSource.getTopHeadlines();
  }
}