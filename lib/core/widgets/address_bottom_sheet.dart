import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../shared/models/address_model.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

class AddressBottomSheet extends StatelessWidget {
  final List<AddressModel> addresses;
  final int? selectedId;
  final Function(AddressModel) onSelect;
  final VoidCallback onAddNew;

  const AddressBottomSheet({
    super.key,
    required this.addresses,
    this.selectedId,
    required this.onSelect,
    required this.onAddNew,
  });

  static void show(
    BuildContext context, {
    required List<AddressModel> addresses,
    int? selectedId,
    required Function(AddressModel) onSelect,
    required VoidCallback onAddNew,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddressBottomSheet(
        addresses: addresses,
        selectedId: selectedId,
        onSelect: onSelect,
        onAddNew: onAddNew,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Select Delivery Location',
            style: AppTextStyles.headlineMedium,
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: addresses.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final address = addresses[index];
              final isSelected = address.id == selectedId;
              return GestureDetector(
                onTap: () {
                  onSelect(address);
                  context.pop();
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.warmWhite : AppColors.white,
                    border: Border.all(
                      color: isSelected ? AppColors.darkBrown : AppColors.textLight.withOpacity(0.1),
                      width: isSelected ? 1.5 : 1,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.beige.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          address.icon,
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  address.label,
                                  style: AppTextStyles.labelMedium,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: address.type == 'Delivery' ? AppColors.sage.withOpacity(0.2) : AppColors.golden.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    address.type.toUpperCase(),
                                    style: AppTextStyles.badge.copyWith(
                                      color: address.type == 'Delivery' ? AppColors.darkBrown : AppColors.darkBrown,
                                      fontSize: 8,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              address.address,
                              style: AppTextStyles.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle,
                          color: AppColors.darkBrown,
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              context.pop();
              onAddNew();
            },
            child: CustomPaint(
              painter: _DashedBorderPainter(
                color: AppColors.textLight.withOpacity(0.5),
                strokeWidth: 1.5,
                dashPattern: 6,
                dashSpace: 4,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                width: double.infinity,
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add, color: AppColors.textLight),
                    const SizedBox(width: 8),
                    Text(
                      'Add New Address',
                      style: AppTextStyles.labelMedium.copyWith(color: AppColors.textLight),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashPattern;
  final double dashSpace;

  _DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1,
    this.dashPattern = 5,
    this.dashSpace = 3,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(16),
      ));

    final dashPath = Path();
    double distance = 0;
    for (final pathMetric in path.computeMetrics()) {
      while (distance < pathMetric.length) {
        dashPath.addPath(
          pathMetric.extractPath(distance, distance + dashPattern),
          Offset.zero,
        );
        distance += dashPattern + dashSpace;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
