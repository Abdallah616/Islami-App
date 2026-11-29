// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/hadeth_icon.svg
  SvgGenImage get hadethIcon =>
      const SvgGenImage('assets/icons/hadeth_icon.svg');

  /// File path: assets/icons/quran_icon.svg
  SvgGenImage get quranIcon => const SvgGenImage('assets/icons/quran_icon.svg');

  /// File path: assets/icons/radio_icon.svg
  SvgGenImage get radioIcon => const SvgGenImage('assets/icons/radio_icon.svg');

  /// File path: assets/icons/sebha_icon.svg
  SvgGenImage get sebhaIcon => const SvgGenImage('assets/icons/sebha_icon.svg');

  /// File path: assets/icons/sura_number_frame_img.png
  AssetGenImage get suraNumberFrameImg =>
      const AssetGenImage('assets/icons/sura_number_frame_img.png');

  /// File path: assets/icons/time_icon.svg
  SvgGenImage get timeIcon => const SvgGenImage('assets/icons/time_icon.svg');

  /// List of all assets
  List<dynamic> get values => [
    hadethIcon,
    quranIcon,
    radioIcon,
    sebhaIcon,
    suraNumberFrameImg,
    timeIcon,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/bottom_decoration_img.png
  AssetGenImage get bottomDecorationImg =>
      const AssetGenImage('assets/images/bottom_decoration_img.png');

  /// File path: assets/images/header_img.png
  AssetGenImage get headerImg =>
      const AssetGenImage('assets/images/header_img.png');

  /// File path: assets/images/left_corner_img.png
  AssetGenImage get leftCornerImg =>
      const AssetGenImage('assets/images/left_corner_img.png');

  /// File path: assets/images/most_recent_img.png
  AssetGenImage get mostRecentImg =>
      const AssetGenImage('assets/images/most_recent_img.png');

  /// File path: assets/images/quran_background_img.png
  AssetGenImage get quranBackgroundImg =>
      const AssetGenImage('assets/images/quran_background_img.png');

  /// File path: assets/images/right_corner_img.png
  AssetGenImage get rightCornerImg =>
      const AssetGenImage('assets/images/right_corner_img.png');

  /// File path: assets/images/splashLogo.svg
  SvgGenImage get splashLogo =>
      const SvgGenImage('assets/images/splashLogo.svg');

  /// List of all assets
  List<dynamic> get values => [
    bottomDecorationImg,
    headerImg,
    leftCornerImg,
    mostRecentImg,
    quranBackgroundImg,
    rightCornerImg,
    splashLogo,
  ];
}

abstract final class Assets {
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
