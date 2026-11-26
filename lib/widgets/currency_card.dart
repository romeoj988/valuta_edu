import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/currency.dart';
import 'flag_image.dart';
import '../providers/forex_provider.dart';
import '../utils/formatter.dart';

class CurrencyCard extends StatelessWidget {
  final Currency currency;
  const CurrencyCard({super.key, required this.currency});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ForexProvider>();
    final isFav = p.isFavorite(currency.code);
    final isSelected = p.selectedCode == currency.code;
    final trendColor =
        currency.isUp ? const Color(0xFF2E9E5B) : const Color(0xFFD64545);

    return GestureDetector(
      onTap: () => p.selectCurrency(currency.code),
      child: Card(
        elevation: isSelected ? 4 : 1,
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: isSelected ? const Color(0xFF1B998B) : Colors.transparent,
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  FlagImage(currency: currency),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(currency.code,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                  InkWell(
                    onTap: () => p.toggleFavorite(currency.code),
                    child: Icon(
                      isFav ? Icons.star : Icons.star_border,
                      color: Colors.amber.shade700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(currency.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: Colors.black54)),
              const SizedBox(height: 6),
              Row(
                children: [
                  Flexible(
                    child: Text(formatIdr(currency.rateToIdr),
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: Color(0xFF0D3B66))),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    currency.isUp ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                    color: trendColor,
                    size: 22,
                  ),
                  Text('${currency.changePercent.abs().toStringAsFixed(2)}%',
                      style: TextStyle(fontSize: 11, color: trendColor)),
                ],
              ),
              const SizedBox(height: 6),
              Expanded(
                child: Text(currency.fact,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 11, color: Colors.black54, height: 1.25)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
