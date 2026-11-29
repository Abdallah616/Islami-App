import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/models/sura_data_model.dart';
import 'package:islami_app/core/theme/app_colors.dart';

class QuranDetailsView extends StatefulWidget {
  static const String routeName = '/QuranDetailsView';

  const QuranDetailsView({super.key});

  @override
  State<QuranDetailsView> createState() => _QuranDetailsViewState();
}

class _QuranDetailsViewState extends State<QuranDetailsView> {
  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as SuraDataModel;
    if (verses.isEmpty) loadData(data.id);
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(data.nameEN)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Assets.images.leftCornerImg.image(width: 90, height: 90),
                Text(
                  data.nameAR,
                  style: theme.headlineSmall?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                Assets.images.rightCornerImg.image(width: 90, height: 90),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20),
              itemBuilder: (context, index) {
                return Text(
                  '{${index + 1}} ${verses[index]}',
                  style: theme.titleLarge?.copyWith(
                    color: AppColors.primary,
                    height: 2,
                  ),
                  textAlign: TextAlign.center,
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(height: 10);
              },
              itemCount: verses.length,
            ),
          ),
          Assets.images.bottomDecorationImg.image(),
        ],
      ),
    );
  }

  List<String> verses = [];
  Future<void> loadData(String suraId) async {
    String content = await rootBundle.loadString("assets/quran/$suraId.txt");
    log(content);
    verses = content.split('\n');
    setState(() {});
  }
}
