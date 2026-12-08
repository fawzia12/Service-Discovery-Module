import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/service_discovery_providers.dart';
import '../widgets/cart_badge_button.dart';
import '../widgets/chill_search_bar.dart';
import '../widgets/empty_services_view.dart';
import '../widgets/service_list_card.dart';

/// Screen 2: Service Listing — category filtering, search, price filter & sorting.
class ServiceListingScreen extends ConsumerStatefulWidget {
  const ServiceListingScreen({
    super.key,
    this.initialCategoryId,
    this.initialQuery,
  });

  final String? initialCategoryId;
  final String? initialQuery;

  @override
  ConsumerState<ServiceListingScreen> createState() =>
      _ServiceListingScreenState();
}

class _ServiceListingScreenState extends ConsumerState<ServiceListingScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery ?? '');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(listingFilterProvider.notifier)
          .initializeFromRoute(
            categoryId: widget.initialCategoryId,
            query: widget.initialQuery,
          );
    });
  }

  @override
  void didUpdateWidget(covariant ServiceListingScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialCategoryId != widget.initialCategoryId ||
        oldWidget.initialQuery != widget.initialQuery) {
      _searchController.text = widget.initialQuery ?? '';
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref
            .read(listingFilterProvider.notifier)
            .initializeFromRoute(
              categoryId: widget.initialCategoryId,
              query: widget.initialQuery,
            );
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _resolveTitle(ListingFilterState filter) {
    if (filter.selectedCategoryId == null) {
      return 'All services';
    }
    final categories = ref.read(categoriesProvider);
    for (final category in categories) {
      if (category.id == filter.selectedCategoryId) {
        return category.name;
      }
    }
    return 'Services';
  }

  void _resetAll() {
    _searchController.clear();
    ref.read(listingFilterProvider.notifier).resetAll();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    final filter = ref.watch(listingFilterProvider);
    final services = ref.watch(filteredServicesProvider);
    final notifier = ref.read(listingFilterProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
              child: Row(
                children: [
                  _SquareIconButton(
                    icon: Icons.chevron_left_rounded,
                    tooltip: 'Back',
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(AppRoutes.explore);
                      }
                    },
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _resolveTitle(filter),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const CartBadgeButton(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ChillSearchBar(
                controller: _searchController,
                hintText: 'Search services or packages...',
                onChanged: notifier.updateSearchQuery,
                onSubmitted: notifier.updateSearchQuery,
                onClear: () => notifier.updateSearchQuery(''),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 38,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length + 1,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final isAll = index == 0;
                  final category = isAll ? null : categories[index - 1];
                  final isSelected = isAll
                      ? filter.selectedCategoryId == null
                      : filter.selectedCategoryId == category?.id;
                  return _FilterPill(
                    label: isAll ? 'All' : category!.name,
                    isSelected: isSelected,
                    onTap: () => notifier.selectCategory(category?.id),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 36,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                children: [
                  _SortDropdownButton(
                    selected: filter.sortOption,
                    onSelected: notifier.setSortOption,
                  ),
                  const SizedBox(width: 8),
                  for (final range in PriceFilterRange.values) ...[
                    _FilterPill(
                      label: range.label,
                      isSelected: filter.priceFilter == range,
                      compact: true,
                      onTap: () => notifier.setPriceFilter(range),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${services.length} ${services.length == 1 ? 'service' : 'services'} found',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.secondaryText,
                    ),
                  ),
                  if (filter.hasActiveFilters)
                    TextButton(
                      onPressed: _resetAll,
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primaryPurple,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Reset',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: services.isEmpty
                  ? EmptyServicesView(
                      searchQuery: filter.searchQuery,
                      onResetFilters: _resetAll,
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                      itemCount: services.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final service = services[index];
                        return ServiceListCard(
                          service: service,
                          onTap: () => context.pushReplacement(
                            AppRoutes.serviceDetailPath(service.id),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SquareIconButton extends StatelessWidget {
  const _SquareIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Tooltip(
          message: tooltip,
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.subtleBorder),
            ),
            child: Icon(icon, color: AppColors.darkNavy, size: 22),
          ),
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected
          ? (compact ? AppColors.lightPurple : AppColors.primaryPurple)
          : AppColors.white,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 12 : 14,
            vertical: compact ? 6 : 8,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: isSelected ? AppColors.primaryPurple : AppColors.border,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: compact ? 11.5 : 12.5,
              fontWeight: FontWeight.w600,
              color: isSelected
                  ? (compact ? AppColors.primaryPurple : AppColors.white)
                  : AppColors.darkNavy,
            ),
          ),
        ),
      ),
    );
  }
}

class _SortDropdownButton extends StatelessWidget {
  const _SortDropdownButton({
    required this.selected,
    required this.onSelected,
  });

  final ServiceSortOption selected;
  final ValueChanged<ServiceSortOption> onSelected;

  @override
  Widget build(BuildContext context) {
    final isNonDefault = selected != ServiceSortOption.recommended;
    return PopupMenuButton<ServiceSortOption>(
      initialValue: selected,
      onSelected: onSelected,
      color: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      itemBuilder: (context) => [
        for (final option in ServiceSortOption.values)
          PopupMenuItem<ServiceSortOption>(
            value: option,
            child: Row(
              children: [
                Icon(
                  option == selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  size: 18,
                  color: option == selected
                      ? AppColors.primaryPurple
                      : AppColors.secondaryText,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    option.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: option == selected
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: AppColors.darkNavy,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isNonDefault ? AppColors.lightPurple : AppColors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isNonDefault ? AppColors.primaryPurple : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.swap_vert_rounded,
              size: 16,
              color: isNonDefault
                  ? AppColors.primaryPurple
                  : AppColors.darkNavy,
            ),
            const SizedBox(width: 4),
            Text(
              selected == ServiceSortOption.recommended
                  ? 'Sort'
                  : selected.label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: isNonDefault
                    ? AppColors.primaryPurple
                    : AppColors.darkNavy,
              ),
            ),
            const SizedBox(width: 2),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16,
              color: isNonDefault
                  ? AppColors.primaryPurple
                  : AppColors.darkNavy,
            ),
          ],
        ),
      ),
    );
  }
}
