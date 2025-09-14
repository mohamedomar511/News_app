class NewsApiModel {
  List news;

  NewsApiModel({required this.news});

  factory NewsApiModel.getJson({required Map<String, dynamic> json}) {
    return NewsApiModel(news: json["articles"]);
  }
}
