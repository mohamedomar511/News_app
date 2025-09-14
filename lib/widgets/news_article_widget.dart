import 'package:flutter/material.dart';
import 'package:news_mec/models/news_article_model.dart';
import 'package:news_mec/models/textstyle_model.dart';
import 'package:news_mec/screens/web_view_screen.dart';

class NewsArticleWidget extends StatelessWidget {
  const NewsArticleWidget({super.key, required this.newsArticleModel});
  final NewsArticleModel newsArticleModel;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WebViewScreen(url: newsArticleModel.url),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.network(
                newsArticleModel.image,
                height: 230,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12, top: 4),
                child: Text(
                  newsArticleModel.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style(),
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
                child: Text(
                  newsArticleModel.subTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
