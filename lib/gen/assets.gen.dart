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
import 'package:lottie/lottie.dart' as _lottie;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// Directory path: assets/images/categories
  $AssetsImagesCategoriesGen get categories =>
      const $AssetsImagesCategoriesGen();

  /// File path: assets/images/logo-white.png
  AssetGenImage get logoWhite =>
      const AssetGenImage('assets/images/logo-white.png');

  /// File path: assets/images/logo.png
  AssetGenImage get logo => const AssetGenImage('assets/images/logo.png');

  /// List of all assets
  List<AssetGenImage> get values => [logoWhite, logo];
}

class $AssetsJsonGen {
  const $AssetsJsonGen();

  /// File path: assets/json/ai-logo.json
  LottieGenImage get aiLogo => const LottieGenImage('assets/json/ai-logo.json');

  /// List of all assets
  List<LottieGenImage> get values => [aiLogo];
}

class $AssetsSvgGen {
  const $AssetsSvgGen();

  /// File path: assets/svg/apple.svg
  SvgGenImage get apple => const SvgGenImage('assets/svg/apple.svg');

  /// File path: assets/svg/chat-active.svg
  SvgGenImage get chatActive => const SvgGenImage('assets/svg/chat-active.svg');

  /// File path: assets/svg/chat-inactive.svg
  SvgGenImage get chatInactive =>
      const SvgGenImage('assets/svg/chat-inactive.svg');

  /// File path: assets/svg/google.svg
  SvgGenImage get google => const SvgGenImage('assets/svg/google.svg');

  /// File path: assets/svg/home-active.svg
  SvgGenImage get homeActive => const SvgGenImage('assets/svg/home-active.svg');

  /// File path: assets/svg/home-inactive.svg
  SvgGenImage get homeInactive =>
      const SvgGenImage('assets/svg/home-inactive.svg');

  /// File path: assets/svg/inbox-active.svg
  SvgGenImage get inboxActive =>
      const SvgGenImage('assets/svg/inbox-active.svg');

  /// File path: assets/svg/inbox-inactive.svg
  SvgGenImage get inboxInactive =>
      const SvgGenImage('assets/svg/inbox-inactive.svg');

  /// File path: assets/svg/sparkles-active.svg
  SvgGenImage get sparklesActive =>
      const SvgGenImage('assets/svg/sparkles-active.svg');

  /// File path: assets/svg/sparkles-inactive.svg
  SvgGenImage get sparklesInactive =>
      const SvgGenImage('assets/svg/sparkles-inactive.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    apple,
    chatActive,
    chatInactive,
    google,
    homeActive,
    homeInactive,
    inboxActive,
    inboxInactive,
    sparklesActive,
    sparklesInactive,
  ];
}

class $AssetsImagesCategoriesGen {
  const $AssetsImagesCategoriesGen();

  /// File path: assets/images/categories/host-an-event.png
  AssetGenImage get hostAnEvent =>
      const AssetGenImage('assets/images/categories/host-an-event.png');

  /// File path: assets/images/categories/list-a-property.png
  AssetGenImage get listAProperty =>
      const AssetGenImage('assets/images/categories/list-a-property.png');

  /// File path: assets/images/categories/offer-a-service.png
  AssetGenImage get offerAService =>
      const AssetGenImage('assets/images/categories/offer-a-service.png');

  /// File path: assets/images/categories/offer-help.png
  AssetGenImage get offerHelp =>
      const AssetGenImage('assets/images/categories/offer-help.png');

  /// File path: assets/images/categories/post-a-job.png
  AssetGenImage get postAJob =>
      const AssetGenImage('assets/images/categories/post-a-job.png');

  /// File path: assets/images/categories/promote-a-gig.png
  AssetGenImage get promoteAGig =>
      const AssetGenImage('assets/images/categories/promote-a-gig.png');

  /// File path: assets/images/categories/random.png
  AssetGenImage get random =>
      const AssetGenImage('assets/images/categories/random.png');

  /// File path: assets/images/categories/rent-my.png
  AssetGenImage get rentMy =>
      const AssetGenImage('assets/images/categories/rent-my.png');

  /// File path: assets/images/categories/sell-a-product.png
  AssetGenImage get sellAProduct =>
      const AssetGenImage('assets/images/categories/sell-a-product.png');

  /// File path: assets/images/categories/sell-my-used-stuff.png
  AssetGenImage get sellMyUsedStuff =>
      const AssetGenImage('assets/images/categories/sell-my-used-stuff.png');

  /// File path: assets/images/categories/share-a-skill.png
  AssetGenImage get shareASkill =>
      const AssetGenImage('assets/images/categories/share-a-skill.png');

  /// File path: assets/images/categories/share-expertise.png
  AssetGenImage get shareExpertise =>
      const AssetGenImage('assets/images/categories/share-expertise.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    hostAnEvent,
    listAProperty,
    offerAService,
    offerHelp,
    postAJob,
    promoteAGig,
    random,
    rentMy,
    sellAProduct,
    sellMyUsedStuff,
    shareASkill,
    shareExpertise,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsJsonGen json = $AssetsJsonGen();
  static const $AssetsSvgGen svg = $AssetsSvgGen();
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

class LottieGenImage {
  const LottieGenImage(this._assetName, {this.flavors = const {}});

  final String _assetName;
  final Set<String> flavors;

  _lottie.LottieBuilder lottie({
    Animation<double>? controller,
    bool? animate,
    _lottie.FrameRate? frameRate,
    bool? repeat,
    bool? reverse,
    _lottie.LottieDelegates? delegates,
    _lottie.LottieOptions? options,
    void Function(_lottie.LottieComposition)? onLoaded,
    _lottie.LottieImageProviderFactory? imageProviderFactory,
    Key? key,
    AssetBundle? bundle,
    Widget Function(BuildContext, Widget, _lottie.LottieComposition?)?
    frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    double? width,
    double? height,
    BoxFit? fit,
    AlignmentGeometry? alignment,
    String? package,
    bool? addRepaintBoundary,
    FilterQuality? filterQuality,
    void Function(String)? onWarning,
    _lottie.LottieDecoder? decoder,
    _lottie.RenderCache? renderCache,
    bool? backgroundLoading,
  }) {
    return _lottie.Lottie.asset(
      _assetName,
      controller: controller,
      animate: animate,
      frameRate: frameRate,
      repeat: repeat,
      reverse: reverse,
      delegates: delegates,
      options: options,
      onLoaded: onLoaded,
      imageProviderFactory: imageProviderFactory,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      package: package,
      addRepaintBoundary: addRepaintBoundary,
      filterQuality: filterQuality,
      onWarning: onWarning,
      decoder: decoder,
      renderCache: renderCache,
      backgroundLoading: backgroundLoading,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
