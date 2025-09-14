import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_mec/cubits/news_cubit.dart';
import 'package:news_mec/models/card_home_model.dart';
import 'package:news_mec/models/textstyle_model.dart';
import 'package:news_mec/screens/news_screen.dart';

class CardHomeWidget extends StatelessWidget {
  const CardHomeWidget({
    super.key,
    required this.cardHomeModel,
    required this.category,
  });
  final CardHomeModel cardHomeModel;
  final String category;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return InkWell(
      onTap: () {
        context.read<NewsCubit>().fetchNews(category);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NewsScreen(category: category),
          ),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Image.network(
              cardHomeModel.image,
              width: width * 0.42,
              height: height * 0.25,
              fit: BoxFit.cover,
            ),
            Positioned(
              top: 90,
              left: 10,
              child: Text(cardHomeModel.text, style: style()),
            ),
          ],
        ),
      ),
    );
  }
}
