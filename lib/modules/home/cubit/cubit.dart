import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/modules/home/cubit/state.dart';

import '../../../core/apis/api_manager.dart';
import '../../../core/apis/models/news_response.dart';
import '../../../core/constants/category_data.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(InitState());
  final ApiManager _apiManager = ApiManager();

  CategoryData? selectedCategory;
  Source? selectedSource;

  List<Articles> articles = [];
  List<Source> sources = [];

  Future<void> init() async {
    emit(InitState());

    if (selectedCategory == null) return;

    await getSources();
    await getNews(null);
  }

  Future<void> getNews(String? sourceId) async {
    emit(GetNewsLoadingState());

    try {
      final data = await _apiManager.getNews(sourceId ?? selectedSource!.id);

      articles = data;

      emit(GetNewsSuccessState());
    } catch (e) {
      emit(GetNewsErrorState());
      print(e);
    }
  }

  Future<void> getSources() async {
    emit(GetSourceLoadingState());

    try {
      if (selectedCategory == null) {
        emit(GetSourceErrorState());
        return;
      }

      final data = await _apiManager.getSources(selectedCategory!.name);

      sources = data;
      selectedSource = sources.isNotEmpty ? sources.first : null;

      emit(GetSourceSuccessState());
    } catch (e) {
      emit(GetSourceErrorState());
      print(e);
    }
  }

  void onSelectedCategory(CategoryData category) {
    selectedCategory = category;
    emit(OnChangeCategoryState());
  }

  void setCategoryNull() {
    selectedCategory = null;
    emit(OnChangeCategoryState());
  }

  void onSourceTap(int index) {
    selectedSource = sources[index];
    getNews(selectedSource!.id);
  }
}
