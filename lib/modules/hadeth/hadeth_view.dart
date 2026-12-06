import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/models/hadeeth_data_model.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/modules/hadeth/hadeth_details_view.dart';
import 'package:islami_app/modules/hadeth/widgets/hadeeth_card_item.dart';

class HadethView extends StatefulWidget {
  const HadethView({super.key});

  @override
  State<HadethView> createState() => _HadethViewState();
}

class _HadethViewState extends State<HadethView> {
  List<HadeethDataModel> _hadeethData = [];
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (_hadeethData.isEmpty) loadHadeeth();
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Assets.images.hadithImg.provider(),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        spacing: 20,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Assets.images.headerImg.image(),
          ),
          Expanded(
            child: CarouselSlider(
              items: _hadeethData.map((hadeeth) {
                return HadeethCardItem(hadeethModel: hadeeth);
              }).toList(),
              options: CarouselOptions(
                height: MediaQuery.of(context).size.height * 0.6,
                aspectRatio: 16 / 9,
                viewportFraction: 0.8,
                initialPage: 0,
                enableInfiniteScroll: false,
                reverse: false,
                autoPlay: false,
                autoPlayInterval: Duration(seconds: 3),
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> loadHadeeth() async {
    for (int i = 1; i <= 50; i++) {
      final content = await rootBundle.loadString('assets/hadeeth/h$i.txt');
      final titleLength = content.indexOf('\n');
      final title = content.substring(0, titleLength);
      final description = content.substring(titleLength + 1);
      final hadeeth = HadeethDataModel(title: title, description: description);
      _hadeethData.add(hadeeth);
    }
    setState(() {});
  }
}
