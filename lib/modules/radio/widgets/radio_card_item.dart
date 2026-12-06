import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/theme/app_colors.dart';

class RadioCardItem extends StatelessWidget {
  final String title;
  final bool isPlaying;
  final bool isMuted;
  final void Function()? onPlayTap;
  final void Function()? onMuteTap;

  const RadioCardItem({
    super.key,
    required this.title,
    required this.isPlaying,
    required this.isMuted,
    required this.onPlayTap,
    required this.onMuteTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Container(
      height: 140,
      clipBehavior: .antiAlias,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: .circular(20),
      ),
      child: Stack(
        alignment: .bottomCenter,
        children: [
          if (isPlaying)
            Assets.images.soundWaveImg.image()
          else
            Assets.images.bottomDecorationImg.image(
              width: .infinity,
              color: AppColors.darkBlack,
            ),
          Padding(
            padding: const .symmetric(horizontal: 16, vertical: 8),
            child: Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: .ellipsis,
                  textAlign: .center,
                  style: theme.titleLarge?.copyWith(color: AppColors.darkBlack),
                ),
                Row(
                  spacing: 10,
                  mainAxisAlignment: .center,
                  children: [
                    const Spacer(),
                    IconButton(
                      onPressed: onPlayTap,
                      icon: isPlaying
                          ? Assets.icons.pauseIcon.svg()
                          : Assets.icons.playIcon.svg(),
                    ),
                    Expanded(
                      child: Align(
                        alignment: .centerLeft,
                        child: IconButton(
                          onPressed: onMuteTap,
                          icon: isMuted
                              ? Assets.icons.volumeMuteIcon.svg()
                              : Assets.icons.volumeHighIcon.svg(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
