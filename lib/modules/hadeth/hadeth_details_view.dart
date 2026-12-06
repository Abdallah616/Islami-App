import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/models/hadeeth_data_model.dart';
import 'package:islami_app/core/theme/app_colors.dart';

class HadethDetailsView extends StatefulWidget {
  static const String routeName = '/HadethDetailsView';

  const HadethDetailsView({super.key});

  @override
  State<HadethDetailsView> createState() => _HadethDetailsViewState();
}

class _HadethDetailsViewState extends State<HadethDetailsView> {
  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as HadeethDataModel;
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Assets.images.leftCornerImg.image(width: 90, height: 90),
                Text(
                  data.title,
                  style: theme.headlineSmall?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                Assets.images.rightCornerImg.image(width: 90, height: 90),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: .symmetric(horizontal: 22),
              child: Text(
                data.description,
                style: theme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  height: 2,
                ),
                textAlign: .center,
              ),
            ),
          ),
          Assets.images.bottomDecorationImg.image(),
        ],
      ),
    );
  }
}
