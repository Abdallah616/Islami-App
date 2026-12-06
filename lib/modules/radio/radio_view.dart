import 'package:flutter/material.dart';
import 'package:islami_app/core/gen/assets.gen.dart';
import 'package:islami_app/core/theme/app_colors.dart';
import 'package:islami_app/modules/radio/widgets/radio_card_item.dart';

class RadioView extends StatefulWidget {
  const RadioView({super.key});

  @override
  State<RadioView> createState() => _RadioViewState();
}

class _RadioViewState extends State<RadioView> {
  final List<String> _radios = const [
    'Radio Ibrahim Al-Akdar',
    'Radio Al-Qaria Yassen',
    'Radio Ahmed Al-trabulsi',
    'Radio Addokali Mohammad Alalim',
  ];

  final List<String> _reciters = const [
    'Ibrahim Al-Akdar',
    'Akram Alalaqmi',
    'Majed Al-Enezi',
    'Malik shaibat Alhamed',
  ];

  int? _playingRadioIndex;
  int? _playingReciterIndex;
  final Set<int> _mutedRadios = {};
  final Set<int> _mutedReciters = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return DefaultTabController(
      length: 2,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: Assets.images.radioBackgroundImg.provider(),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const .symmetric(horizontal: 16.0),
          child: Column(
            children: [
              Padding(
                padding: const .symmetric(horizontal: 24, vertical: 16),
                child: Assets.images.headerImg.image(),
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.darkBlack.withValues(alpha: 0.7),
                  borderRadius: .circular(12),
                ),
                child: TabBar(
                  tabs: [
                    Tab(child: const Text('Radio')),
                    Tab(child: const Text('Reciters')),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: .only(top: 16),
                  child: TabBarView(
                    children: [
                      _buildAudioList(
                        items: _radios,
                        playingIndex: _playingRadioIndex,
                        mutedSet: _mutedRadios,
                        onPlayToggle: (index) {
                          setState(() {
                            _playingReciterIndex = null;
                            _playingRadioIndex = _playingRadioIndex == index
                                ? null
                                : index;
                          });
                        },
                        onMuteToggle: (index) {
                          setState(() {
                            if (!_mutedRadios.remove(index)) {
                              _mutedRadios.add(index);
                            }
                          });
                        },
                      ),
                      _buildAudioList(
                        items: _reciters,
                        playingIndex: _playingReciterIndex,
                        mutedSet: _mutedReciters,
                        onPlayToggle: (index) {
                          setState(() {
                            _playingRadioIndex = null;
                            _playingReciterIndex = _playingReciterIndex == index
                                ? null
                                : index;
                          });
                        },
                        onMuteToggle: (index) {
                          setState(() {
                            if (!_mutedReciters.remove(index)) {
                              _mutedReciters.add(index);
                            }
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAudioList({
    required List<String> items,
    required int? playingIndex,
    required Set<int> mutedSet,
    required void Function(int value) onPlayToggle,
    required void Function(int value) onMuteToggle,
  }) {
    return ListView.separated(
      padding: const .only(bottom: 16),
      itemCount: items.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        return RadioCardItem(
          title: items[index],
          isPlaying: playingIndex == index,
          isMuted: mutedSet.contains(index),
          onPlayTap: () => onPlayToggle(index),
          onMuteTap: () => onMuteToggle(index),
        );
      },
    );
  }
}
