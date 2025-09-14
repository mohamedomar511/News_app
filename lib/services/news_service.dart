import 'package:dio/dio.dart';
import 'package:news_mec/models/news_api_model.dart';

class NewsService {
  static Dio dio = Dio();
  static Future<NewsApiModel> getData({required String category}) async {
    Response response = await dio.get(
      'https://newsapi.org/v2/top-headlines?country=us&apiKey=4a612f03373a4de0bb250667e13ee5fb&category=$category',
    );
    if (response.statusCode == 200) {
      return NewsApiModel.getJson(json: response.data);
    } else {
      throw Exception("Error in Request");
    }
  }
}
