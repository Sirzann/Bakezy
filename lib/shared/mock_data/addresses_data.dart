import '../models/address_model.dart';

final List<AddressModel> mockAddresses = [
  AddressModel(
    id: 1,
    label: 'Baker Street',
    address: '123 Baker Street, Soho, London W1F 0TH',
    icon: '🏠',
    type: 'Pickup',
    isDefault: false,
  ),
  AddressModel(
    id: 2,
    label: 'Office',
    address: "45 King's Road, Chelsea, London SW3 4ND",
    icon: '💼',
    type: 'Delivery',
    isDefault: false,
  ),
  AddressModel(
    id: 3,
    label: 'Home',
    address: '78 Elm Park, Kensington, London W8 5QN',
    icon: '🏡',
    type: 'Delivery',
    isDefault: true,
  ),
];
