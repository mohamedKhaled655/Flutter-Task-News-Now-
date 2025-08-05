
import 'package:news_flutter/core/utils/app_constants.dart';
import 'package:news_flutter/data/datasource/remote/remote_data_source.dart';
import 'package:news_flutter/data/models/article_model.dart';

import '../../../core/network/dio_client.dart';

class RemoteDataSourceImpl implements NewsRemoteDataSource{
   final DioClient dioClient;

  RemoteDataSourceImpl(this.dioClient);
  
  @override
  Future<List<Article>> getTopHeadlines()async {
    final response = await dioClient.getData(
      endPoint: "top-headlines",
      query: {
            'country': 'us',
            'apiKey': AppConstants.apikey,
      }
    );

    final articles = (response.data['articles'] as List).map((json)=>Article.fromJson(json)).toList();

    return articles;

  }
}