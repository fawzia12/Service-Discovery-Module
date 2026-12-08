import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../models/home_service.dart';

/// Displays Chill Ghar's `#EEEAFE` service visual used across cards and hero headers.
class ServiceArtwork extends StatelessWidget {
  const ServiceArtwork({
    super.key,
    required this.service,
    this.width,
    this.height = 120,
    this.borderRadius = 14,
    this.iconSize = 44,
    this.showCategoryTag = false,
  });

  final HomeService service;
  final double? width;
  final double height;
  final double borderRadius;
  final double iconSize;
  final bool showCategoryTag;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.lightPurple,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -height * 0.28,
            right: -height * 0.2,
            child: Container(
              width: height * 0.72,
              height: height * 0.72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryPurple.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            bottom: -height * 0.32,
            left: -height * 0.18,
            child: Container(
              width: height * 0.64,
              height: height * 0.64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryPurple.withValues(alpha: 0.06),
              ),
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                service.icon,
                size: iconSize,
                color: AppColors.primaryPurple,
              ),
              Positioned(
                right: -6,
                top: -6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    service.accentIcon,
                    size: iconSize * 0.34,
                    color: AppColors.primaryPurple,
                  ),
                ),
              ),
            ],
          ),
          if (showCategoryTag)
            Positioned(
              right: 16,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  service.categoryLabel,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: AppColors.secondaryText,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
