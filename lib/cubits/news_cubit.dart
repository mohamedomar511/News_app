import 'package:news_mec/cubits/news_state.dart';

import 'package:bloc/bloc.dart';
import 'package:news_mec/services/news_service.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(NewsInitial());

  Future<void> fetchNews(String category) async {
    emit(NewsLoading());
    try {
      final newsData = await NewsService.getData(category: category);
      emit(NewsSuccess(newsData: newsData));
    } catch (e) {
      emit(NewsFailure(errorMessage: e.toString()));
    }
  }
}
