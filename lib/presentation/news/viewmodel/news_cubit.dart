

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_flutter/domain/usecase/get_top_headlines_usecase.dart';
import 'package:news_flutter/presentation/news/viewmodel/news_state.dart';

class NewsCubit extends Cubit<NewsState>{
  final GetTopHeadlinesUsecase getTopHeadlinesUsecase;

  NewsCubit(this.getTopHeadlinesUsecase) : super(NewsInitialState());

  Future<void> fetchNews()async{
    emit(NewsLoadingState());
    try{
      final articles = await getTopHeadlinesUsecase();
      emit(NewsSuccessState(articles));
    }catch (e){
      emit(NewsErrorState("Failed to load news"));
    }
  }
}