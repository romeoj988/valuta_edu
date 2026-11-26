import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/forex_provider.dart';

class RegionChips extends StatelessWidget {
  const RegionChips({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ForexProvider>();
    final regions = p.regions;

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: regions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final r = regions[i];
          final selected = r == p.selectedRegion;
          return ChoiceChip(
            label: Text(r),
            selected: selected,
            onSelected: (_) => p.setRegion(r),
            selectedColor: const Color(0xFF0D3B66),
            backgroundColor: Colors.white,
            showCheckmark: false,
            side: BorderSide.none,
            labelStyle: TextStyle(
              color: selected ? Colors.white : const Color(0xFF0D3B66),
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
          );
        },
      ),
    );
  }
}
