import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../models/home_service.dart';
import '../providers/service_discovery_providers.dart';
import '../widgets/cart_badge_button.dart';
import '../widgets/category_tile.dart';
import '../widgets/chill_search_bar.dart';
import '../widgets/empty_services_view.dart';
import '../widgets/popular_service_card.dart';
import '../widgets/service_list_card.dart';

/// Screen 1: Explore Services — inspired by Chill Ghar's `03 - Home` Figma screen.
class ExploreServicesScreen extends ConsumerStatefulWidget {
  const ExploreServicesScreen({super.key});

  @override
  ConsumerState<ExploreServicesScreen> createState() =>
      _ExploreServicesScreenState();
}

class _ExploreServicesScreenState extends ConsumerState<ExploreServicesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _inlineQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openListing({String? categoryId, String? query}) {
    final uri = Uri(
      path: AppRoutes.services,
      queryParameters: {
        if (categoryId != null && categoryId.isNotEmpty) 'category': categoryId,
        if (query != null && query.trim().isNotEmpty) 'q': query.trim(),
      },
    );
    context.push(uri.toString());
  }

  void _openServiceDetails(HomeService service) {
    context.push(AppRoutes.serviceDetailPath(service.id));
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    final allServices = ref.watch(allServicesProvider);
    final popular = ref.watch(popularServicesProvider);
    final recommended = ref.watch(recommendedServicesProvider);

    final hasQuery = _inlineQuery.trim().isNotEmpty;
    final searchResults = hasQuery
        ? allServices.where((s) => s.matchesQuery(_inlineQuery)).toList()
        : const <HomeService>[];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ExploreHeader(
                      onLocationTap: () => _openListing(),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Salaam, Ayesha',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 14),
                    ChillSearchBar(
                      controller: _searchController,
                      hintText: 'Search car wash, laundry, mehndi',
                      onChanged: (value) {
                        setState(() => _inlineQuery = value.trim());
                      },
                      onSubmitted: (value) {
                        if (value.trim().isEmpty) return;
                        _openListing(query: value);
                      },
                      onClear: () {
                        setState(() => _inlineQuery = '');
                      },
                    ),
                    if (!hasQuery) ...[
                      const SizedBox(height: 18),
                      _UrgentBookingBanner(
                        onBookNow: () => _openListing(),
                      ),
                      const SizedBox(height: 22),
                      _SectionTitleRow(
                        title: 'Services',
                        actionLabel: 'See all',
                        onAction: () => _openListing(),
                      ),
                      const SizedBox(height: 14),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: categories.length + 1,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              mainAxisSpacing: 14,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.78,
                            ),
                        itemBuilder: (context, index) {
                          if (index == categories.length) {
                            return CategoryTile(
                              label: 'More',
                              icon: Icons.more_horiz_rounded,
                              onTap: () => _openListing(),
                            );
                          }
                          final category = categories[index];
                          return CategoryTile(
                            label: category.name,
                            icon: category.icon,
                            onTap: () => _openListing(categoryId: category.id),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (hasQuery) ...[
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
                sliver: SliverToBoxAdapter(
                  child: _SectionTitleRow(
                    title: 'Search results (${searchResults.length})',
                    actionLabel: 'Filter & sort',
                    onAction: () => _openListing(query: _inlineQuery),
                  ),
                ),
              ),
              if (searchResults.isEmpty)
                SliverToBoxAdapter(
                  child: EmptyServicesView(
                    searchQuery: _inlineQuery,
                    onResetFilters: () {
                      _searchController.clear();
                      setState(() => _inlineQuery = '');
                    },
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                  sliver: SliverList.separated(
                    itemCount: searchResults.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final service = searchResults[index];
                      return ServiceListCard(
                        service: service,
                        onTap: () => _openServiceDetails(service),
                      );
                    },
                  ),
                ),
            ] else ...[
              if (popular.isNotEmpty) ...[
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
                  sliver: SliverToBoxAdapter(
                    child: _SectionTitleRow(
                      title: 'Popular services',
                      actionLabel: 'See all',
                      onAction: () => _openListing(),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 226,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      scrollDirection: Axis.horizontal,
                      itemCount: popular.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final service = popular[index];
                        return PopularServiceCard(
                          service: service,
                          onTap: () => _openServiceDetails(service),
                        );
                      },
                    ),
                  ),
                ),
              ],
              if (recommended.isNotEmpty) ...[
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                  sliver: SliverToBoxAdapter(
                    child: _SectionTitleRow(
                      title: 'Recommended for you',
                      actionLabel: 'View all',
                      onAction: () => _openListing(),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                  sliver: SliverList.separated(
                    itemCount: recommended.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final service = recommended[index];
                      return ServiceListCard(
                        service: service,
                        onTap: () => _openServiceDetails(service),
                      );
                    },
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _ExploreHeader extends StatelessWidget {
  const _ExploreHeader({required this.onLocationTap});

  final VoidCallback onLocationTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: onLocationTap,
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.lightPurple,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.location_on_outlined,
                    color: AppColors.primaryPurple,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Deliver to',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: AppColors.secondaryText,
                        ),
                      ),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              'Home, F-10/3',
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 2),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 18,
                            color: AppColors.darkNavy,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        const CartBadgeButton(),
      ],
    );
  }
}

class _UrgentBookingBanner extends StatelessWidget {
  const _UrgentBookingBanner({required this.onBookNow});

  final VoidCallback onBookNow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            AppColors.primaryPurple,
            AppColors.primaryPurpleGradientEnd,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need it right now?',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'A pro at your door in about 60 min.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.white.withValues(alpha: 0.9),
                    fontSize: 12.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          ElevatedButton(
            onPressed: onBookNow,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.primaryPurple,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Book now',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitleRow extends StatelessWidget {
  const _SectionTitleRow({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primaryPurple,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            actionLabel,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
