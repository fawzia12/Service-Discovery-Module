/// Package tier required by the Service Details specification.
enum PackageTier {
  basic('Basic'),
  standard('Standard'),
  premium('Premium');

  const PackageTier(this.label);
  final String label;
}

/// Selectable tier package for a home service.
class ServicePackage {
  const ServicePackage({
    required this.id,
    required this.tier,
    required this.name,
    required this.featuresSummary,
    required this.price,
    required this.includedItems,
  });

  final String id;
  final PackageTier tier;
  final String name;
  final String featuresSummary;
  final int price;
  final List<String> includedItems;
}
