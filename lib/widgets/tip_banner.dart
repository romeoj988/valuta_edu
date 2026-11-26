import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/forex_provider.dart';

class TipBanner extends StatelessWidget {
  const TipBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ForexProvider>();
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF0D3B66), Color(0xFF1B998B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -14,
            top: -14,
            child: Icon(Icons.lightbulb,
                size: 110, color: Colors.white.withAlpha(40)),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('TAHUKAH KAMU? ${p.tipNumber}/${p.tipTotal}',
                      style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0D3B66))),
                ),
                const SizedBox(height: 10),
                Text(p.currentTip,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 14, height: 1.35)),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: p.nextTip,
                    style:
                        TextButton.styleFrom(foregroundColor: Colors.white),
                    icon: const Icon(Icons.navigate_next),
                    label: const Text('Tips berikutnya'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
