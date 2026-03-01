import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/address_model.dart';
import '../../../shared/mock_data/addresses_data.dart';

final selectedAddressProvider = StateProvider<int>((ref) {
  final defaultAddress = mockAddresses.firstWhere((a) => a.isDefault, orElse: () => mockAddresses.first);
  return defaultAddress.id;
});

final addressesProvider = Provider<List<AddressModel>>((ref) {
  return mockAddresses;
});

// Mock ProfileNotifier for now
class ProfileState {}

class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier() : super(ProfileState());
}

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  return ProfileNotifier();
});
