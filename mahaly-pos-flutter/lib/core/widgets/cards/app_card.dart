/// ==================== App Card ====================
/// Standardized card widget following design system.

import 'package:flutter/material.dart';
import '../../constants/dimensions.dart';
import '../../theme/app_colors.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.color,
    this.borderRadius,
    this.elevation,
    this.onTap,
    this.onLongPress,
    this.border,
    this.gradient,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final BorderRadius? borderRadius;
  final double? elevation;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Border? border;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final borderRadiusValue =
        borderRadius ?? BorderRadius.circular(AppDimensions.cardRadius);

    Widget cardContent = Container(
      padding: padding ?? const EdgeInsets.all(AppDimensions.paddingM),
      decoration: BoxDecoration(
        color: gradient == null ? (color ?? AppColors.cardLight) : null,
        gradient: gradient,
        borderRadius: borderRadiusValue,
        border: border,
        boxShadow: elevation != null && elevation! > 0
            ? [
                BoxShadow(
                  color: AppColors.shadowLight,
                  blurRadius: elevation! * 2,
                  offset: Offset(0, elevation!),
                ),
              ]
            : null,
      ),
      child: child,
    );

    if (onTap != null || onLongPress != null) {
      cardContent = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          borderRadius: borderRadiusValue,
          child: cardContent,
        ),
      );
    }

    if (margin != null) {
      cardContent = Padding(padding: margin!, child: cardContent);
    }

    return cardContent;
  }
}

/// Stats card for dashboard
class AppStatsCard extends StatelessWidget {
  const AppStatsCard({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    this.icon,
    this.iconColor,
    this.trend,
    this.trendUp,
    this.onTap,
  });

  final String title;
  final String value;
  final String? subtitle;
  final IconData? icon;
  final Color? iconColor;
  final String? trend;
  final bool? trendUp;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      elevation: AppDimensions.cardElevation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondaryLight,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (icon != null)
                Container(
                  padding: const EdgeInsets.all(AppDimensions.paddingS),
                  decoration: BoxDecoration(
                    color: (iconColor ?? AppColors.primaryGreen).withValues(
                      alpha: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  ),
                  child: Icon(
                    icon,
                    size: AppDimensions.iconM,
                    color: iconColor ?? AppColors.primaryGreen,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingM),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          if (subtitle != null || trend != null) ...[
            const SizedBox(height: AppDimensions.spacingXS),
            Row(
              children: [
                if (trend != null) ...[
                  Icon(
                    trendUp == true
                        ? Icons.trending_up
                        : trendUp == false
                        ? Icons.trending_down
                        : Icons.trending_flat,
                    size: AppDimensions.iconS,
                    color: trendUp == true
                        ? AppColors.success
                        : trendUp == false
                        ? AppColors.error
                        : AppColors.textMutedLight,
                  ),
                  const SizedBox(width: AppDimensions.spacingXS),
                  Text(
                    trend!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: trendUp == true
                          ? AppColors.success
                          : trendUp == false
                          ? AppColors.error
                          : AppColors.textMutedLight,
                    ),
                  ),
                ],
                if (subtitle != null) ...[
                  if (trend != null)
                    const SizedBox(width: AppDimensions.spacingS),
                  Expanded(
                    child: Text(
                      subtitle!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textMutedLight,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}
