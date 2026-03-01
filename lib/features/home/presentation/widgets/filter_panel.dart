import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';

class FilterPanel extends StatefulWidget {
  final List<String> activeFilters;
  final Function(List<String>) onApply;
  final VoidCallback onClear;
  final bool isExpanded;

  const FilterPanel({
    super.key,
    required this.activeFilters,
    required this.onApply,
    required this.onClear,
    required this.isExpanded,
  });

  @override
  State<FilterPanel> createState() => _FilterPanelState();
}

class _FilterPanelState extends State<FilterPanel> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _heightFactor;
  late Animation<double> _opacity;

  final List<String> _allFilters = [
    'Organic',
    'Vegan',
    'Gluten-Free',
    'Contains Nuts',
    'Contains Dairy',
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _heightFactor = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _opacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
    );

    if (widget.isExpanded) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(covariant FilterPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isExpanded != oldWidget.isExpanded) {
      if (widget.isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ClipRect(
          child: Align(
            alignment: Alignment.topCenter,
            heightFactor: _heightFactor.value,
            child: Opacity(
              opacity: _opacity.value,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.textLight.withOpacity(0.1),
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Filters', style: AppTextStyles.labelLarge),
                        if (widget.activeFilters.isNotEmpty)
                          GestureDetector(
                            onTap: widget.onClear,
                            child: Text(
                              'Clear all',
                              style: AppTextStyles.labelMedium.copyWith(
                                color: AppColors.terracotta,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _allFilters.map((filter) {
                        final isActive = widget.activeFilters.contains(filter);
                        return GestureDetector(
                          onTap: () {
                            final newFilters = List<String>.from(widget.activeFilters);
                            if (isActive) {
                              newFilters.remove(filter);
                            } else {
                              newFilters.add(filter);
                            }
                            widget.onApply(newFilters);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: isActive ? AppColors.darkBrown : AppColors.warmWhite,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isActive
                                    ? AppColors.darkBrown
                                    : AppColors.textLight.withOpacity(0.2),
                              ),
                            ),
                            child: Text(
                              filter,
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: isActive ? AppColors.white : AppColors.text,
                                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
