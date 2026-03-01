import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../profile/providers/profile_provider.dart';
import '../../../../core/widgets/address_bottom_sheet.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';

class AddressHeader extends ConsumerWidget {
  const AddressHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedId = ref.watch(selectedAddressProvider);
    final addresses = ref.read(addressesProvider);
    final selectedAddress = addresses.firstWhere(
      (a) => a.id == selectedId,
      orElse: () => addresses.first,
    );

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () {
              AddressBottomSheet.show(
                context,
                addresses: addresses,
                selectedId: selectedId,
                onSelect: (address) {
                  ref.read(selectedAddressProvider.notifier).state = address.id;
                },
                onAddNew: () {
                  // Navigate to add new address
                  // context.push('/profile/addresses/new');
                },
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      selectedAddress.type.toUpperCase(),
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.textLight,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.textLight,
                      size: 16,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      selectedAddress.label,
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.darkBrown,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      selectedAddress.address.split(',')[0],
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.text,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.textLight.withOpacity(0.1),
                  ),
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: AppColors.darkBrown,
                  size: 24,
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: AppColors.terracotta,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
