import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/forex_provider.dart';
import '../widgets/app_header.dart';
import '../widgets/converter_card.dart';
import '../widgets/currency_card.dart';
import '../widgets/region_chips.dart';
import '../widgets/search_field.dart';
import '../widgets/tip_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.watch<ForexProvider>().filtered;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppHeader(),
                  TipBanner(),
                  ConverterCard(),
                  SizedBox(height: 16),
                  SearchField(),
                  SizedBox(height: 12),
                  RegionChips(),
                  Padding(
                    padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Text('Daftar Mata Uang',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0D3B66))),
                  ),
                ],
              ),
            ),
            if (items.isEmpty)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: Column(
                    children: [
                      Icon(Icons.search_off, size: 56, color: Colors.black26),
                      SizedBox(height: 8),
                      Text('Mata uang tidak ditemukan',
                          style: TextStyle(color: Colors.black54)),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                sliver: SliverGrid(
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => CurrencyCard(currency: items[i]),
                    childCount: items.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
