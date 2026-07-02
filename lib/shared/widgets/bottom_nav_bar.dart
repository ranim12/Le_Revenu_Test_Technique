import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class AppBottomNavBar extends StatefulWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  State<AppBottomNavBar> createState() => _AppBottomNavBarState();
}

class _AppBottomNavBarState extends State<AppBottomNavBar>
    with TickerProviderStateMixin {
  static const _items = [
    _NavItemData(
      icon: Icons.home_rounded,
      outlinedIcon: Icons.home_outlined,
      label: 'Accueil',
    ),
    _NavItemData(
      icon: Icons.candlestick_chart_rounded,
      outlinedIcon: Icons.candlestick_chart_outlined,
      label: 'Bourse',
    ),
    _NavItemData(
      icon: Icons.play_circle_rounded,
      outlinedIcon: Icons.play_circle_outline_rounded,
      label: 'Vidéos',
    ),
    _NavItemData(
      icon: Icons.person_rounded,
      outlinedIcon: Icons.person_outline_rounded,
      label: 'Profil',
    ),
  ];

  late AnimationController _slideController;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _slideAnimation =
        Tween<double>(
          begin: widget.currentIndex.toDouble(),
          end: widget.currentIndex.toDouble(),
        ).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );
  }

  @override
  void didUpdateWidget(AppBottomNavBar old) {
    super.didUpdateWidget(old);
    if (old.currentIndex != widget.currentIndex) {
      _slideAnimation =
          Tween<double>(
            begin: old.currentIndex.toDouble(),
            end: widget.currentIndex.toDouble(),
          ).animate(
            CurvedAnimation(
              parent: _slideController,
              curve: Curves.easeOutCubic,
            ),
          );
      _slideController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.only(left: 16, right: 16, bottom: bottomPadding + 12),
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: AppColors.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.14),
              blurRadius: 32,
              spreadRadius: -4,
              offset: const Offset(0, 8),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemWidth = constraints.maxWidth / _items.length;
            final indicatorWidth = 76.0;

            return Stack(
              alignment: Alignment.center,
              children: [
                // ── Liquid sliding indicator ──
                AnimatedBuilder(
                  animation: _slideAnimation,
                  builder: (context, _) {
                    final offset =
                        _slideAnimation.value * itemWidth +
                        (itemWidth - indicatorWidth) / 2;
                    return Positioned(
                      left: offset,
                      child: Container(
                        width: indicatorWidth,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(32),
                        ),
                      ),
                    );
                  },
                ),
                // ── Nav items ──
                Row(
                  children: List.generate(_items.length, (i) {
                    return _NavItem(
                      data: _items[i],
                      isSelected: widget.currentIndex == i,
                      onTap: () {
                        HapticFeedback.lightImpact();
                        widget.onTap(i);
                      },
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NavItemData {
  const _NavItemData({
    required this.icon,
    required this.outlinedIcon,
    required this.label,
  });
  final IconData icon;
  final IconData outlinedIcon;
  final String label;
}

class _NavItem extends StatefulWidget {
  const _NavItem({
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  final _NavItemData data;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _bounceAnim;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _bounceAnim = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 0.75,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 30,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.75,
          end: 1.15,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.15,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 30,
      ),
    ]).animate(_bounceController);

    if (widget.isSelected) _bounceController.value = 1.0;
  }

  @override
  void didUpdateWidget(_NavItem old) {
    super.didUpdateWidget(old);
    if (widget.isSelected && !old.isSelected) {
      _bounceController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ── Icon ──
            ScaleTransition(
              scale: _bounceAnim,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, anim) => ScaleTransition(
                  scale: CurvedAnimation(
                    parent: anim,
                    curve: Curves.easeOutBack,
                  ),
                  child: child,
                ),
                child: Icon(
                  widget.isSelected
                      ? widget.data.icon
                      : widget.data.outlinedIcon,
                  key: ValueKey(widget.isSelected),
                  size: 22,
                  color: widget.isSelected
                      ? AppColors.secondary
                      : AppColors.textTertiary,
                ),
              ),
            ),
            const SizedBox(height: 2),
            // ── Label ──
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: AppTextStyles.navLabel.copyWith(
                color: widget.isSelected
                    ? AppColors.secondary
                    : AppColors.textTertiary,
                fontWeight: widget.isSelected
                    ? FontWeight.w700
                    : FontWeight.w400,
                fontSize: widget.isSelected ? 10.5 : 10,
              ),
              child: Text(widget.data.label),
            ),
          ],
        ),
      ),
    );
  }
}
