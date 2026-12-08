import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/dummy_services_data.dart';
import '../models/cart_item.dart';
import '../models/home_service.dart';
import '../models/service_category.dart';
import '../models/service_package.dart';

/// Price filter buckets used on the Service Listing screen.
enum PriceFilterRange {
  all('All prices'),
  under600('Under Rs 600'),
  from600To1100('Rs 600 - 1,100'),
  above1100('Rs 1,100+');

  const PriceFilterRange(this.label);
  final String label;

  bool matches(int startingPrice) {
    return switch (this) {
      PriceFilterRange.all => true,
      PriceFilterRange.under600 => startingPrice < 600,
      PriceFilterRange.from600To1100 =>
        startingPrice >= 600 && startingPrice <= 1100,
      PriceFilterRange.above1100 => startingPrice > 1100,
    };
  }
}

/// Sort modes available on the Service Listing screen.
enum ServiceSortOption {
  recommended('Recommended'),
  priceLowToHigh('Price: Low to High'),
  priceHighToLow('Price: High to Low'),
  topRated('Top Rated');

  const ServiceSortOption(this.label);
  final String label;
}

/// Immutable filter & sort state for the Service Listing screen.
class ListingFilterState {
  const ListingFilterState({
    this.selectedCategoryId,
    this.searchQuery = '',
    this.priceFilter = PriceFilterRange.all,
    this.sortOption = ServiceSortOption.recommended,
  });

  final String? selectedCategoryId;
  final String searchQuery;
  final PriceFilterRange priceFilter;
  final ServiceSortOption sortOption;

  bool get hasActiveFilters =>
      selectedCategoryId != null ||
      searchQuery.trim().isNotEmpty ||
      priceFilter != PriceFilterRange.all ||
      sortOption != ServiceSortOption.recommended;

  ListingFilterState copyWith({
    String? Function()? selectedCategoryId,
    String? searchQuery,
    PriceFilterRange? priceFilter,
    ServiceSortOption? sortOption,
  }) {
    return ListingFilterState(
      selectedCategoryId: selectedCategoryId != null
          ? selectedCategoryId()
          : this.selectedCategoryId,
      searchQuery: searchQuery ?? this.searchQuery,
      priceFilter: priceFilter ?? this.priceFilter,
      sortOption: sortOption ?? this.sortOption,
    );
  }
}

/// Manages search, category, price filter, and sorting state for Service Listing.
class ListingFilterNotifier extends Notifier<ListingFilterState> {
  @override
  ListingFilterState build() => const ListingFilterState();

  void initializeFromRoute({String? categoryId, String? query}) {
    final normalizedCategory =
        (categoryId == null || categoryId.isEmpty || categoryId == 'all')
        ? null
        : categoryId;
    state = ListingFilterState(
      selectedCategoryId: normalizedCategory,
      searchQuery: query?.trim() ?? '',
      priceFilter: PriceFilterRange.all,
      sortOption: ServiceSortOption.recommended,
    );
  }

  void selectCategory(String? categoryId) {
    state = state.copyWith(selectedCategoryId: () => categoryId);
  }

  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setPriceFilter(PriceFilterRange range) {
    state = state.copyWith(priceFilter: range);
  }

  void setSortOption(ServiceSortOption option) {
    state = state.copyWith(sortOption: option);
  }

  void resetAll() {
    state = const ListingFilterState();
  }
}

/// Tracks the currently selected package ID for a given service ID.
class SelectedPackageNotifier extends FamilyNotifier<String, String> {
  @override
  String build(String arg) {
    final service = DummyServicesData.services.firstWhere(
      (s) => s.id == arg,
      orElse: () => DummyServicesData.services.first,
    );
    return service.defaultPackage.id;
  }

  void selectPackage(String packageId) {
    state = packageId;
  }
}

/// Manages the in-memory booking cart across all three screens.
class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() => const [];

  void addItem(HomeService service, ServicePackage package) {
    final existingIndex = state.indexWhere(
      (item) => item.service.id == service.id && item.package.id == package.id,
    );

    if (existingIndex >= 0) {
      final updated = [...state];
      final current = updated[existingIndex];
      updated[existingIndex] = current.copyWith(quantity: current.quantity + 1);
      state = updated;
    } else {
      state = [...state, CartItem(service: service, package: package)];
    }
  }

  void removeItem(String serviceId, String packageId) {
    state = state
        .where(
          (item) =>
              !(item.service.id == serviceId && item.package.id == packageId),
        )
        .toList();
  }

  void clear() {
    state = const [];
  }
}

final categoriesProvider = Provider<List<ServiceCategory>>(
  (ref) => DummyServicesData.categories,
);

final allServicesProvider = Provider<List<HomeService>>(
  (ref) => DummyServicesData.services,
);

final popularServicesProvider = Provider<List<HomeService>>(
  (ref) => ref.watch(allServicesProvider).where((s) => s.isPopular).toList(),
);

final recommendedServicesProvider = Provider<List<HomeService>>(
  (ref) =>
      ref.watch(allServicesProvider).where((s) => s.isRecommended).toList(),
);

final listingFilterProvider =
    NotifierProvider<ListingFilterNotifier, ListingFilterState>(
      ListingFilterNotifier.new,
    );

final filteredServicesProvider = Provider<List<HomeService>>((ref) {
  final services = ref.watch(allServicesProvider);
  final filter = ref.watch(listingFilterProvider);
  final normalizedQuery = filter.searchQuery.trim().toLowerCase();

  final filtered = services.where((service) {
    if (filter.selectedCategoryId != null &&
        service.categoryId != filter.selectedCategoryId) {
      return false;
    }

    if (!filter.priceFilter.matches(service.startingPrice)) {
      return false;
    }

    if (normalizedQuery.isNotEmpty && !service.matchesQuery(normalizedQuery)) {
      return false;
    }

    return true;
  }).toList();

  switch (filter.sortOption) {
    case ServiceSortOption.recommended:
      filtered.sort((a, b) {
        final scoreA = (a.isRecommended ? 2 : 0) + (a.isPopular ? 1 : 0);
        final scoreB = (b.isRecommended ? 2 : 0) + (b.isPopular ? 1 : 0);
        return scoreB.compareTo(scoreA);
      });
    case ServiceSortOption.priceLowToHigh:
      filtered.sort((a, b) => a.startingPrice.compareTo(b.startingPrice));
    case ServiceSortOption.priceHighToLow:
      filtered.sort((a, b) => b.startingPrice.compareTo(a.startingPrice));
    case ServiceSortOption.topRated:
      filtered.sort((a, b) => b.rating.compareTo(a.rating));
  }

  return filtered;
});

final serviceByIdProvider = Provider.family<HomeService?, String>((
  ref,
  serviceId,
) {
  final services = ref.watch(allServicesProvider);
  for (final service in services) {
    if (service.id == serviceId) return service;
  }
  return null;
});

final selectedPackageIdProvider =
    NotifierProvider.family<SelectedPackageNotifier, String, String>(
      SelectedPackageNotifier.new,
    );

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);

final cartItemCountProvider = Provider<int>(
  (ref) => ref
      .watch(cartProvider)
      .fold<int>(0, (sum, item) => sum + item.quantity),
);

final cartTotalProvider = Provider<int>(
  (ref) => ref
      .watch(cartProvider)
      .fold<int>(0, (sum, item) => sum + item.lineTotal),
);
