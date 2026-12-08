import 'package:flutter/material.dart';

/// Represents a home service category displayed on Explore and Listing screens.
class ServiceCategory {
  const ServiceCategory({
    required this.id,
    required this.name,
    required this.icon,
  });

  final String id;
  final String name;
  final IconData icon;
}
