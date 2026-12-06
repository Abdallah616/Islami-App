import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/models/hadeeth_data_model.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/modules/hadeth/hadeth_details_view.dart';

class HadeethCardItem extends StatelessWidget {
  final HadeethDataModel hadeethModel;
  const HadeethCardItem({super.key, required this.hadeethModel});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Bounceable(
      hitTestBehavior: .opaque,
      onTap: () {
        Navigator.pushNamed(
          context,
          HadethDetailsView.routeName,
          arguments: hadeethModel,
        );
      },
      child: Container(
        padding: EdgeInsets.only(left: 12, top: 12, right: 12),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: Assets.images.hadithCardBackground.provider(),
          ),
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Assets.images.leftCornerImg.image(
                  width: 80,
                  height: 80,
                  color: AppColors.darkBlack,
                ),
                Expanded(
                  child: Text(
                    hadeethModel.title,
                    style: theme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                ),
                Assets.images.rightCornerImg.image(
                  width: 80,
                  height: 80,
                  color: AppColors.darkBlack,
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(
                  hadeethModel.description,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: theme.bodyLarge,
                ),
              ),
            ),
            Assets.images.bottomDecorationImg.image(color: AppColors.darkBlack),
          ],
        ),
      ),
    );
  }
}
