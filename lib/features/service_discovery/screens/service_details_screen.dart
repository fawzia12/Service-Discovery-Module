import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/currency_formatter.dart';
import '../models/home_service.dart';
import '../models/service_package.dart';
import '../providers/service_discovery_providers.dart';
import '../widgets/cart_badge_button.dart';
import '../widgets/package_option_card.dart';
import '../widgets/service_artwork.dart';

/// Screen 3: Service Details — directly implements Chill Ghar's `04 - Services` Figma screen.
class ServiceDetailsScreen extends ConsumerWidget {
  const ServiceDetailsScreen({super.key, required this.serviceId});

  final String serviceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.watch(serviceByIdProvider(serviceId));
    if (service == null) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(title: const Text('Service not found')),
        body: Center(
          child: FilledButton(
            onPressed: () => context.go(AppRoutes.explore),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primaryPurple,
            ),
            child: const Text('Back to Explore'),
          ),
        ),
      );
    }

    final selectedPackageId = ref.watch(selectedPackageIdProvider(service.id));
    final selectedPackage = service.packages.firstWhere(
      (p) => p.id == selectedPackageId,
      orElse: () => service.defaultPackage,
    );

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HeroHeader(
                    service: service,
                    onBack: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(AppRoutes.explore);
                      }
                    },
                    onShare: () {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Text(
                              'Share link ready for ${service.name}',
                            ),
                          ),
                        );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          service.name,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        _MetadataRow(service: service),
                        const SizedBox(height: 12),
                        Text(
                          service.fullDescription,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                fontSize: 12.5,
                                height: 1.5,
                                color: AppColors.secondaryText,
                              ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Choose a package',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        for (var i = 0; i < service.packages.length; i++) ...[
                          PackageOptionCard(
                            package: service.packages[i],
                            isSelected:
                                service.packages[i].id == selectedPackage.id,
                            onTap: () => ref
                                .read(
                                  selectedPackageIdProvider(
                                    service.id,
                                  ).notifier,
                                )
                                .selectPackage(service.packages[i].id),
                          ),
                          if (i < service.packages.length - 1)
                            const SizedBox(height: 12),
                        ],
                        const SizedBox(height: 22),
                        Text(
                          'What is included',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 10),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutCubic,
                          alignment: Alignment.topLeft,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 180),
                            switchInCurve: Curves.easeOut,
                            layoutBuilder: (currentChild, _) =>
                                currentChild ?? const SizedBox.shrink(),
                            child: Column(
                              key: ValueKey(selectedPackage.id),
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final point
                                    in selectedPackage.includedItems) ...[
                                  _IncludedPointRow(text: point),
                                  const SizedBox(height: 10),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _FixedBottomCheckoutBar(
            selectedPackage: selectedPackage,
            onAddToCart: () {
              ref.read(cartProvider.notifier).addItem(service, selectedPackage);
              final navKey = ref.read(rootNavigatorKeyProvider);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    persist: false,
                    duration: const Duration(seconds: 3),
                    content: Text(
                      'Added ${selectedPackage.name} (${selectedPackage.tier.label}) · ${formatRs(selectedPackage.price)}',
                    ),
                    action: SnackBarAction(
                      label: 'View cart',
                      textColor: AppColors.lightPurple,
                      onPressed: () {
                        final targetContext = navKey.currentContext;
                        if (targetContext != null && targetContext.mounted) {
                          showCartPreviewSheet(targetContext);
                        }
                      },
                    ),
                  ),
                );
            },
          ),
        ],
      ),
    );
  }
}

class _HeroHeader extends StatelessWidget {
  const _HeroHeader({
    required this.service,
    required this.onBack,
    required this.onShare,
  });

  final HomeService service;
  final VoidCallback onBack;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;
    return Container(
      width: double.infinity,
      height: 196 + topPadding,
      color: AppColors.lightPurple,
      child: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.only(top: topPadding * 0.45),
              child: ServiceArtwork(
                service: service,
                width: double.infinity,
                height: 196 + topPadding,
                borderRadius: 0,
                iconSize: 64,
                showCategoryTag: true,
              ),
            ),
          ),
          Positioned(
            top: topPadding + 14,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _FloatingCircleButton(
                  icon: Icons.chevron_left_rounded,
                  tooltip: 'Go back',
                  radius: 12,
                  onTap: onBack,
                ),
                Row(
                  children: [
                    const CartBadgeButton(),
                    const SizedBox(width: 8),
                    _FloatingCircleButton(
                      icon: Icons.share_outlined,
                      tooltip: 'Share service',
                      radius: 14,
                      onTap: onShare,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingCircleButton extends StatelessWidget {
  const _FloatingCircleButton({
    required this.icon,
    required this.tooltip,
    required this.radius,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final double radius;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(radius),
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: onTap,
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(icon, color: AppColors.darkNavy, size: 21),
          ),
        ),
      ),
    );
  }
}

class _MetadataRow extends StatelessWidget {
  const _MetadataRow({required this.service});

  final HomeService service;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.star_rounded,
              color: AppColors.starAmber,
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(
              service.rating.toStringAsFixed(1),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.darkNavy,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              '(${service.reviewCount})',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.schedule_rounded,
              color: AppColors.secondaryText,
              size: 15,
            ),
            const SizedBox(width: 4),
            Text(service.duration, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.location_on_outlined,
              color: AppColors.secondaryText,
              size: 15,
            ),
            const SizedBox(width: 4),
            Text(
              service.locationLabel,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ],
    );
  }
}

class _IncludedPointRow extends StatelessWidget {
  const _IncludedPointRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 1),
          child: Icon(
            Icons.check_rounded,
            size: 17,
            color: AppColors.successGreen,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 12.5,
              height: 1.35,
              color: AppColors.darkNavy,
            ),
          ),
        ),
      ],
    );
  }
}

class _FixedBottomCheckoutBar extends StatelessWidget {
  const _FixedBottomCheckoutBar({
    required this.selectedPackage,
    required this.onAddToCart,
  });

  final ServicePackage selectedPackage;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: const Border(top: BorderSide(color: AppColors.subtleBorder)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 14),
          child: Row(
            children: [
              SizedBox(
                width: 98,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondaryText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      layoutBuilder: (currentChild, _) => Align(
                        alignment: Alignment.centerLeft,
                        child: currentChild,
                      ),
                      child: Text(
                        formatRs(selectedPackage.price),
                        key: ValueKey(selectedPackage.price),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: AppColors.darkNavy,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 49,
                  child: FilledButton(
                    onPressed: onAddToCart,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryPurple,
                      foregroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Add to cart',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
