import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';

class SortMenu extends StatelessWidget {
  final String selectedSort;
  final Function(String) onSelect;
  final List<String> options;

  const SortMenu({
    super.key,
    required this.selectedSort,
    required this.onSelect,
    required this.options,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: onSelect,
      itemBuilder: (context) {
        return options.map((option) {
          final isSelected = option == selectedSort;
          return PopupMenuItem<String>(
            value: option,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  option,
                  style: isSelected
                      ? AppTextStyles.labelMedium.copyWith(color: AppColors.darkBrown)
                      : AppTextStyles.bodyMedium,
                ),
                if (isSelected)
                  const Icon(Icons.check, size: 18, color: AppColors.darkBrown),
              ],
            ),
          );
        }).toList();
      },
      offset: const Offset(0, 40),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.textLight.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.sort, size: 18, color: AppColors.darkBrown),
            const SizedBox(width: 8),
            Text(
              selectedSort,
              style: AppTextStyles.labelSmall.copyWith(color: AppColors.darkBrown),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.textLight),
          ],
        ),
      ),
    );
  }
}
