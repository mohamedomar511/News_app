import 'package:flutter/material.dart';
import 'package:news_mec/models/card_home_model.dart';
import 'package:news_mec/models/textstyle_model.dart';
import 'package:news_mec/widgets/card_home_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('News Day', style: style())),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Row(
              children: [
                CardHomeWidget(
                  cardHomeModel: CardHomeModel(
                    image:
                        'https://mitratranslations.com/wp-content/uploads/2017/03/global-business-1.jpg',
                    text: 'Business',
                  ),
                  category: 'business',
                ),
                const SizedBox(width: 20),
                CardHomeWidget(
                  cardHomeModel: CardHomeModel(
                    image:
                        'https://assets.superblog.ai/site_cuid_clr6oh1no0006rmr89yhkxgu8/images/image-41-3-1712752581555-compressed.png',
                    text: 'Sports',
                  ),
                  category: 'sports',
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                CardHomeWidget(
                  cardHomeModel: CardHomeModel(
                    image:
                        'https://thaiindia.net/images/entertainment_industry.jpeg',
                    text: 'Entertainment',
                  ),
                  category: 'entertainment',
                ),
                const SizedBox(width: 20),
                CardHomeWidget(
                  cardHomeModel: CardHomeModel(
                    image:
                        'https://health-e.in/wp-content/uploads/2023/09/family-shape-figure-with-heart-stethoscope.webp',
                    text: 'Health',
                  ),
                  category: 'health',
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                CardHomeWidget(
                  cardHomeModel: CardHomeModel(
                    image:
                        'https://www.soka.edu/sites/default/files/styles/carousel__standard/public/images/2019-10/Chemistry_iStock-496442732.jpg?h=f2fcf546&itok=XXdACYwx',
                    text: 'Science',
                  ),
                  category: 'science',
                ),
                const SizedBox(width: 20),
                CardHomeWidget(
                  cardHomeModel: CardHomeModel(
                    image:
                        'https://static.vecteezy.com/system/resources/thumbnails/023/056/329/small_2x/programmer-people-working-laptops-or-smartphones-with-ai-artificial-intelligence-software-engineer-coding-on-laptop-computers-with-technology-icons-and-binary-code-big-data-ai-bot-digital-machine-photo.jpg',
                    text: 'Technology',
                  ),
                  category: 'technology',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
