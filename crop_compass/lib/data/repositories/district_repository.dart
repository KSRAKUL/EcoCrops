import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/district.dart';

/// Loads the bundled district and crop dataset.
class DistrictRepository {
  DistrictRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  static const assetPath = 'assets/data/districts.json';

  final AssetBundle _bundle;

  /// Returns every district in alphabetical order.
  Future<List<District>> load() async {
    final json = jsonDecode(await _bundle.loadString(assetPath)) as List;
    return [
      for (final item in json) District.fromJson(item as Map<String, dynamic>),
    ]..sort((a, b) => a.name.compareTo(b.name));
  }
}
