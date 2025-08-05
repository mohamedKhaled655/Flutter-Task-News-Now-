

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_flutter/data/datasource/remote/remote_data_source_impl.dart';
import 'package:news_flutter/data/repo_impl/news_repo_impl.dart';
import 'package:news_flutter/presentation/news/view/widgets/news_screen_body.dart';
import 'package:news_flutter/presentation/news/viewmodel/news_cubit.dart';

import '../../../core/network/dio_client.dart';
import '../../../domain/usecase/get_top_headlines_usecase.dart' show GetTopHeadlinesUsecase;



class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NewsCubit(GetTopHeadlinesUsecase(NewsRepoImpl(RemoteDataSourceImpl(DioClient()))))..fetchNews(),
      child: Scaffold(
        appBar: AppBar(title: const Text('News Now')),
        body: const NewsScreenBody(),
      ),
    );
  }
}
