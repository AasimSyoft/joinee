import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../common_libs.dart';

extension CacheForExtension on Ref<Object?> {
  /// Keeps the provider alive for [duration].
  void cacheFor(Duration duration) {
    final link = keepAlive();
    final timer = Timer(duration, link.close);
    onDispose(timer.cancel);
  }
}

extension RefAsListenable on Ref {
  ValueListenable<T> asValueListenable<T>(ProviderBase<T> provider) {
    final valueNotifier = ValueNotifier(read(provider));

    final providerSubscription = listen<T>(provider, (_, next) {
      // Only update if the value has actually changed
      if (valueNotifier.value != next) {
        valueNotifier.value = next;
      }
    });

    onResume(() {
      final latestValue = read(provider);
      if (valueNotifier.value != latestValue) {
        valueNotifier.value = latestValue;
      }
    });

    onDispose(() {
      providerSubscription.close();
      valueNotifier.dispose();
    });

    return valueNotifier;
  }
}

extension BuildContextX on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;

  ThemeData get theme => Theme.of(this);

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showTextSnackBar(
    String text,
  ) => ScaffoldMessenger.of(this).showSnackBar(SnackBar(content: Text(text)));
}

extension MapExtension on Map<String, dynamic> {
  Map<String, dynamic> removeEmptyValues() {
    return Map.fromEntries(
      entries.where((element) => element.value != null && element.value != ''),
    );
  }

  Map<String, dynamic> removeNullValues() {
    return Map.fromEntries(entries.where((element) => element.value != null));
  }

  Map<String, dynamic> replaceNullWithEmptyString() {
    return Map.fromEntries(
      entries.map((element) => MapEntry(element.key, element.value ?? '')),
    );
  }
}

extension AsyncValueUI on AsyncValue<void> {
  bool get isLoading => this is AsyncLoading<void>;

  // show a snackbar on error only
  void showAlertDialog(BuildContext context, [String? title]) => whenOrNull(
    error: (error, _) {
      showExceptionAlertDialog(
        context: context,
        title: title ?? 'Oops! Something went wrong',
        exception: error,
      );
    },
  );
}

extension StringX on String {
  /// Capitalizes the first letter of the string
  String get capitalized =>
      isNotEmpty ? '${this[0].toUpperCase()}${substring(1)}' : '';

  /// Converts string to Title Case
  String get titleCase => split(' ').map((word) => word.capitalized).join(' ');

  /// Returns true if string is a valid email
  bool get isValidEmail =>
      RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+').hasMatch(this);

  /// remove html tags from string
  String get removeHtmlTags =>
      replaceAll('&nbsp;', ' ').replaceAll(RegExp('<[^>]*>|&[^;]+;'), '');

  /// A simple placeholder that can be used to search all the hardcoded strings
  /// in the code (useful to identify strings that need to be localized).
  String get hardcoded => this;
}
