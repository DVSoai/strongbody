import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class StrongBodyShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;
  final Color color;
  final double colorOpacity;
  final Duration duration;
  final Duration interval;
  final BoxShape? shape;
  final bool enabled;

  const StrongBodyShimmerBox({
    super.key,
    this.width = double.infinity,
    this.height = 16.0,
    this.borderRadius = 8.0,
    this.color = Colors.grey,
    this.colorOpacity = 0.3,
    this.duration = const Duration(seconds: 2),
    this.interval = Duration.zero,
    this.enabled = true,
  }) : shape = BoxShape.rectangle;

  const StrongBodyShimmerBox.circle({
    super.key,
    this.width = 50.0,
    this.height = 50.0,
    this.borderRadius = 0.0,
    this.color = Colors.grey,
    this.colorOpacity = 0.3,
    this.duration = const Duration(seconds: 2),
    this.interval = Duration.zero,
    this.enabled = true,
  }) : shape = BoxShape.circle;

  @override
  Widget build(BuildContext context) {
    final shimmer = Shimmer(
      duration: duration,
      interval: interval,
      color: color,
      colorOpacity: colorOpacity,
      enabled: enabled,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color.withValues(alpha: colorOpacity),
          shape: shape ?? BoxShape.rectangle,
          borderRadius: shape == BoxShape.circle ? null : BorderRadius.circular(borderRadius),
        ),
      ),
    );
    return shape == BoxShape.circle
        ? ClipOval(child: shimmer)
        : ClipRRect(borderRadius: BorderRadius.circular(borderRadius), child: shimmer);
  }
}
