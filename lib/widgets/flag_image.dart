import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/currency.dart';

/// Menampilkan bendera. Bendera Uni Eropa digambar langsung (tanpa internet),
/// bendera lain memakai Image.network dengan ikon cadangan.
class FlagImage extends StatelessWidget {
  final Currency currency;
  final double width;
  final double height;

  const FlagImage({
    super.key,
    required this.currency,
    this.width = 34,
    this.height = 24,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox(
        width: width,
        height: height,
        child: currency.flagCode == 'eu'
            ? _EuFlag(width: width, height: height)
            : Image.network(
                currency.flagUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFE3EAF3),
                  child: Icon(Icons.flag, size: height * 0.7),
                ),
              ),
      ),
    );
  }
}

class _EuFlag extends StatelessWidget {
  final double width;
  final double height;
  const _EuFlag({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    final starSize = height * 0.22;
    final radius = height * 0.33;
    return Container(
      color: const Color(0xFF003399),
      child: Stack(
        children: List.generate(12, (i) {
          final angle = 2 * math.pi * i / 12 - math.pi / 2;
          return Positioned(
            left: width / 2 + radius * math.cos(angle) - starSize / 2,
            top: height / 2 + radius * math.sin(angle) - starSize / 2,
            child: Icon(Icons.star,
                size: starSize, color: const Color(0xFFFFCC00)),
          );
        }),
      ),
    );
  }
}
