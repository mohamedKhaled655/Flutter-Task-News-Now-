
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_flutter/presentation/news/viewmodel/news_cubit.dart';
import 'package:news_flutter/presentation/news/viewmodel/news_state.dart';

import 'news_item.dart';



class NewsScreenBody extends StatelessWidget {
  const NewsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          if (state is NewsLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NewsSuccessState) {
            return ListView.builder(
              itemCount: state.articles.length,
              itemBuilder: (context, index) {
                return NewsItem(article: state.articles[index]);
              },
            );
          } else if (state is NewsErrorState) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text("Press to load news"));
        },
      );
  }
}