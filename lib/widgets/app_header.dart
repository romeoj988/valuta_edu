import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/forex_provider.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ForexProvider>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 12, 0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF0D3B66),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.currency_exchange, color: Colors.white),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ValutaEdu',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D3B66))),
                Text('Belajar valuta asing dengan mudah',
                    style: TextStyle(fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                tooltip: 'Tampilkan favorit saja',
                onPressed: p.toggleFavoritesOnly,
                icon: Icon(
                  p.favoritesOnly ? Icons.star : Icons.star_border,
                  color: Colors.amber.shade700,
                  size: 28,
                ),
              ),
              if (p.favoriteCount > 0)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1B998B),
                      shape: BoxShape.circle,
                    ),
                    child: Text('${p.favoriteCount}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
