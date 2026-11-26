import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/models/bottom_bar_item_data.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/modules/hadeth/hadeth_view.dart';
import 'package:islami_app/modules/layout/widgets/bottom_nav_item.dart';
import 'package:islami_app/modules/quran/quranview.dart';
import 'package:islami_app/modules/radio/radio_view.dart';
import 'package:islami_app/modules/sebha/sebha_view.dart';
import 'package:islami_app/modules/times/times_view.dart';

class LayoutView extends StatefulWidget {
  static const String routeName = '/layout_view';
  LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  final List<BottomBarItemData> _bottomBarItem = [
    BottomBarItemData(Assets.icons.quranIcon, 'Quran'),
    BottomBarItemData(Assets.icons.hadethIcon, 'Hadeth'),
    BottomBarItemData(Assets.icons.sebhaIcon, 'Sebha'),
    BottomBarItemData(Assets.icons.radioIcon, 'Radio'),
    BottomBarItemData(Assets.icons.timeIcon, 'Times'),
  ];

  final List<Widget> _pages = [
    QuranView(),
    HadethView(),
    SebhaView(),
    RadioView(),
    TimesView(),
  ];
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        items: _bottomBarItem.map((item) {
          return buildBottomNavItem(icon: item.itemIcon, label: item.itemName);
        }).toList(),
      ),
    );
  }
}
