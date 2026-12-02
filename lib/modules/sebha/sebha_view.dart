import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';

class SebhaView extends StatefulWidget {
  const SebhaView({super.key});

  @override
  State<SebhaView> createState() => _SebhaViewState();
}

class _SebhaViewState extends State<SebhaView> {
  int counter = 0;
  int currentIndex = 0;
  double turns = 0.0;

  final List<String> azkar = const ['سبحان الله', 'الحمد لله', 'الله أكبر'];

  void _onSebhaTab() {
    setState(() {
      counter++;
      turns += 1 / 30;

      if (counter == 33) {
        counter = 0;
        currentIndex = (currentIndex + 1) % azkar.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: Assets.images.sebhaBackGround.provider()),
      ),
      child: Column(
        spacing: 10,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Assets.images.headerImg.image(),
          ),
          Text(
            'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
            textAlign: TextAlign.center,
            style: theme.headlineMedium,
          ),
          Expanded(
            child: GestureDetector(
              onTap: _onSebhaTab,
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Transform.translate(
                    offset: const Offset(0, 5),
                    child: Assets.images.sebhaHeadImg.image(
                      height: size.height * 0.09,
                    ),
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedRotation(
                        turns: turns,
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        child: Assets.images.sebhaBodyImg.image(
                          width: size.width * 0.9,
                          height: size.width * 0.9,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Column(
                        spacing: 20,
                        children: [
                          Text(
                            azkar[currentIndex],
                            textAlign: TextAlign.center,
                            style: theme.headlineMedium,
                          ),
                          Text('$counter', style: theme.headlineMedium),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
