import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'service_package.dart';

class HomeService {
  const HomeService({
    required this.id,
    required this.categoryId,
    required this.categoryLabel,
    required this.name,
    required this.shortDescription,
    required this.fullDescription,
    required this.rating,
    required this.reviewCount,
    required this.duration,
    required this.locationLabel,
    required this.icon,
    required this.accentIcon,
    required this.packages,
    this.isPopular = false,
    this.isRecommended = false,
  });

  final String id;
  final String categoryId;
  final String categoryLabel;
  final String name;
  final String shortDescription;
  final String fullDescription;
  final double rating;
  final int reviewCount;
  final String duration;
  final String locationLabel;
  final IconData icon;
  final IconData accentIcon;
  final List<ServicePackage> packages;
  final bool isPopular;
  final bool isRecommended;

  int get startingPrice => packages.map((p) => p.price).reduce(math.min);

  ServicePackage get defaultPackage => packages.firstWhere(
    (p) => p.tier == PackageTier.standard,
    orElse: () => packages.first,
  );

  bool matchesQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    return name.toLowerCase().contains(normalized) ||
        categoryLabel.toLowerCase().contains(normalized) ||
        shortDescription.toLowerCase().contains(normalized) ||
        fullDescription.toLowerCase().contains(normalized) ||
        packages.any(
          (p) =>
              p.name.toLowerCase().contains(normalized) ||
              p.featuresSummary.toLowerCase().contains(normalized),
        );
  }
}
