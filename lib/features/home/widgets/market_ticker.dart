import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/models/market_index.dart';

/// Bandeau boursier animé affichant les indices en défilement continu.
class MarketTicker extends StatefulWidget {
  const MarketTicker({super.key, required this.indices});

  final List<MarketIndex> indices;

  @override
  State<MarketTicker> createState() => _MarketTickerState();
}

class _MarketTickerState extends State<MarketTicker>
    with SingleTickerProviderStateMixin {
  late final ScrollController _scrollController;
  late final AnimationController _animController;
  final GlobalKey _firstSetKey = GlobalKey();
  double _firstSetWidth = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 25), // Adjusted for smooth constant speed
    )..addListener(_onTick);

    // Measure the width of a single set and then start the animation
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measureAndStart();
    });
  }

  void _measureAndStart() {
    if (!mounted) return;
    final context = _firstSetKey.currentContext;
    if (context != null) {
      final renderBox = context.findRenderObject() as RenderBox?;
      if (renderBox != null && renderBox.hasSize) {
        setState(() {
          _firstSetWidth = renderBox.size.width;
        });
      }
    }
    _animController.repeat();
  }

  void _onTick() {
    if (!_scrollController.hasClients || _firstSetWidth == 0) return;
    // Calculate the offset linearly up to _firstSetWidth
    final targetOffset = _animController.value * _firstSetWidth;
    _scrollController.jumpTo(targetOffset);
  }

  @override
  void dispose() {
    _animController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.indices.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 40,
      color: AppColors.surfaceDark,
      child: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        child: Row(
          children: [
            // First set (measured)
            Row(
              key: _firstSetKey,
              children: widget.indices
                  .map((item) => _TickerItem(index: item))
                  .toList(),
            ),
            // Second set
            Row(
              children: widget.indices
                  .map((item) => _TickerItem(index: item))
                  .toList(),
            ),
            // Third set (safeguard to cover screen width)
            Row(
              children: widget.indices
                  .map((item) => _TickerItem(index: item))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _TickerItem extends StatelessWidget {
  const _TickerItem({required this.index});

  final MarketIndex index;

  @override
  Widget build(BuildContext context) {
    final color = index.isPositive ? AppColors.positive : AppColors.negative;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            index.name,
            style: AppTextStyles.tickerName.copyWith(
              color: Colors.white70,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            index.value.toStringAsFixed(
              index.value < 10 ? 4 : 2,
            ),
            style: AppTextStyles.tickerValue.copyWith(color: Colors.white),
          ),
          const SizedBox(width: 4),
          Text(
            '${index.arrow} ${index.formattedPercent}',
            style: AppTextStyles.labelSmall.copyWith(color: color),
          ),
          // Séparateur
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Container(
              width: 1,
              height: 16,
              color: Colors.white12,
            ),
          ),
        ],
      ),
    );
  }
}
