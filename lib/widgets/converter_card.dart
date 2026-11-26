import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/forex_provider.dart';
import 'flag_image.dart';
import '../utils/formatter.dart';

class ConverterCard extends StatelessWidget {
  const ConverterCard({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ForexProvider>();
    final c = p.selected;

    return Card(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Konverter Mini',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Color(0xFF0D3B66))),
            const SizedBox(height: 2),
            const Text('Ketuk kartu mata uang di bawah untuk memilih',
                style: TextStyle(fontSize: 11, color: Colors.black54)),
            const SizedBox(height: 12),
            Row(
              children: [
                FlagImage(currency: c, width: 36, height: 26),
                const SizedBox(width: 10),
                Text(c.code,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    initialValue: '1',
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    onChanged: p.setAmount,
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: 'Jumlah',
                      filled: true,
                      fillColor: const Color(0xFFF4F7FB),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.arrow_downward,
                    size: 18, color: Color(0xFF1B998B)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(formatIdr(p.converted),
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B998B))),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text('1 ${c.code} = ${formatIdr(c.rateToIdr)}  (kurs dummy)',
                style: const TextStyle(fontSize: 11, color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
