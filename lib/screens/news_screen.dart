import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_mec/cubits/news_cubit.dart';
import 'package:news_mec/cubits/news_state.dart';
import 'package:news_mec/models/news_article_model.dart';
import 'package:news_mec/widgets/news_article_widget.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key, required this.category});
  final String category;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('News day'),
        backgroundColor: Colors.transparent,
      ),
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          if (state is NewsInitial) {
            context.watch<NewsCubit>().fetchNews(category);
          }
          if (state is NewsLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is NewsFailure) {
            return Center(child: Text(state.errorMessage));
          }
          if (state is NewsSuccess) {
            final news = state.newsData.news;
            return ListView.separated(
              itemBuilder: (context, index) {
                var newsIndex = news[index];
                if (newsIndex["urlToImage"] != null &&
                    newsIndex["title"] != null &&
                    newsIndex["description"] != null &&
                    newsIndex["url"] != null) {
                  return NewsArticleWidget(
                    newsArticleModel: NewsArticleModel(
                      image: newsIndex["urlToImage"],
                      title: newsIndex["title"],
                      subTitle: newsIndex["description"],
                      url: newsIndex["url"],
                    ),
                  );
                } else {
                  return SizedBox();
                }
              },
              separatorBuilder: (context, index) => SizedBox(height: 15),
              itemCount: news.length,
            );
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}
