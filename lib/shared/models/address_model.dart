class AddressModel {
  final int id;
  final String label;
  final String address;
  final String icon;
  final String type; // Delivery | Pickup
  final bool isDefault;

  const AddressModel({
    required this.id,
    required this.label,
    required this.address,
    required this.icon,
    required this.type,
    this.isDefault = false,
  });
}
