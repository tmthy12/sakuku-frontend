import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/core/chart_range.dart';
import 'package:sakuku_desktop/providers/tier_list_provider.dart';

import 'dart:async';

class TopTierCard extends StatefulWidget {
  const TopTierCard({super.key});

  @override
  State<TopTierCard> createState() => _TopTierCardState();
}

class _TopTierCardState extends State<TopTierCard> {
  late PageController controller;
  Timer? timer;
  bool isHovering = false;

  @override
  void initState() {
    super.initState();
    final provider = context.read<TierListProvider>();
    controller = PageController(initialPage: provider.currentPage);

    startAutoSlide();
  }

  void startAutoSlide() {
    timer?.cancel();

    timer = Timer.periodic(
      const Duration(seconds: 4),
      (_) {
        final provider = context.read<TierListProvider>();

        if (isHovering || provider.hasInsightOpen) return;

        int nextPage = provider.currentPage + 1;

        if (nextPage > 3) nextPage = 0;

        controller.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOutCubic,
        );
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TierListProvider>();

    final subtitles = [
      "Penjualan terbaik hari ini.",
      "Penjualan terbaik 7 hari terakhir.",
      "Penjualan terbaik 30 hari terakhir.",
      "Penjualan terbaik sepanjang waktu.",
    ];

    return MouseRegion(
      onEnter: (_) {
        isHovering = true;
        timer?.cancel();
      },
      onExit: (_) {
        isHovering = false;
        startAutoSlide();
      },
      child: Container(
        width: 350,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.grey.shade300,
            width: 1,
          ),
          // boxShadow: const [
          //   BoxShadow(
          //     color: Colors.black12,
          //     blurRadius: 10,
          //     offset: Offset(0, 4),
          //   ),
          // ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Produk Terlaris",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: Text(
                subtitles[provider.currentPage],
                key: ValueKey(provider.currentPage),
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: PageView(
                physics: const BouncingScrollPhysics(),
                controller: controller,
                onPageChanged: (index) {
                  context.read<TierListProvider>().setPage(index);
                },
                children: [
                  _buildTierList(context, TierRange.today),
                  _buildTierList(context, TierRange.week),
                  _buildTierList(context, TierRange.month),
                  _buildTierList(context, TierRange.all),
                ],
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  final isActive = provider.currentPage == index;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: isActive ? 12 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: isActive ? const Color(0xFF2F89FF) : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTierList(BuildContext context, TierRange range) {
    final provider = context.watch<TierListProvider>();
    final items = provider.tierlist;

    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (items.isEmpty) {
      return const Center(
        child: Text("Belum ada data"),
      );
    }

    final hero = items.first;
    final second = items.length > 1 ? items[1] : null;
    final third = items.length > 2 ? items[2] : null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "${hero.totalQty}",
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              height: 1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            "pcs sold",
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            hero.namaProduk,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Divider(
            height: 1,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 8),
          if (second != null)
            _buildRankItem(
              rank: 2,
              name: second.namaProduk,
              qty: second.totalQty,
            ),
          if (third != null) ...[
            const SizedBox(height: 6),
            _buildRankItem(
              rank: 3,
              name: third.namaProduk,
              qty: third.totalQty,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRankItem({
    required int rank,
    required String name,
    required int qty,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 22,
          child: Text(
            "#$rank",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          "$qty",
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
