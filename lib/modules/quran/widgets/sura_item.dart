import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/models/sura_data_model.dart';
import 'package:islami_app/core/theme/app_colors.dart';

class SuraItem extends StatelessWidget {
  final SuraDataModel suraDataModel;
  final void Function()? onTap;
  const SuraItem({super.key, required this.suraDataModel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: Row(
        spacing: 24,
        children: [
          Container(
            width: 50,
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: Assets.icons.suraNumberFrameImg.provider(),
              ),
            ),
            child: Text(
              suraDataModel.id,
              style: theme.titleSmall?.copyWith(color: AppColors.secondary),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(suraDataModel.nameEN, style: theme.titleLarge),
              Text(
                '${suraDataModel.ayaNumbers} Verses',
                style: theme.titleSmall?.copyWith(color: AppColors.white),
              ),
            ],
          ),
          Spacer(),
          Text(suraDataModel.nameAR, style: theme.titleLarge),
        ],
      ),
    );
  }
}
