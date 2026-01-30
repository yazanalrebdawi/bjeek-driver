import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TranslationAssetLoader extends AssetLoader {
  final List<String> modules;
  final Map<String, Map<String, dynamic>> _cache = {};

  TranslationAssetLoader({
    this.modules = const ['auth', 'validation', 'vehicle', 'driver', 'map', 'trip'],
  });

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    final cacheKey =
        '${locale.languageCode}_${modules.join('_')}_$path';

    if (_cache.containsKey(cacheKey)) {
      return _cache[cacheKey]!;
    }

    Map<String, dynamic> result = {};

    for (final module in modules) {
      final filePath = '$path/${module}_${locale.languageCode}.json';
      try {
        final jsonString = await rootBundle.loadString(filePath);
        final Map<String, dynamic> map = json.decode(jsonString);
        result = _deepMerge(result, map);
      } catch (e) {
        debugPrint('⚠️ Missing translation: $filePath');
      }
    }

    _cache[cacheKey] = result;
    return result;
  }

  Map<String, dynamic> _deepMerge(
      Map<String, dynamic> original,
      Map<String, dynamic> other,
      ) {
    final merged = Map<String, dynamic>.from(original);
    other.forEach((key, value) {
      if (value is Map<String, dynamic> &&
          merged[key] is Map<String, dynamic>) {
        merged[key] = _deepMerge(merged[key], value);
      } else {
        merged[key] = value;
      }
    });
    return merged;
  }
}

