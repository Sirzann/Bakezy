import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final activeCategoryProvider = StateProvider<String>((ref) => 'All');

final activeFiltersProvider = StateProvider<List<String>>((ref) => []);

final sortByProvider = StateProvider<String>((ref) => 'Default');

final viewModeProvider = StateProvider<String>((ref) => 'list'); // 'list' or 'grid'

final categoriesProvider = Provider<List<String>>((ref) => [
  'All',
  'Breads',
  'Pastries',
  'Cakes',
  'Cookies',
]);

final filtersProvider = Provider<List<String>>((ref) => [
  'Organic',
  'Vegan',
  'Gluten-Free',
  'Contains Nuts',
  'Contains Dairy',
]);

final sortOptionsProvider = Provider<List<String>>((ref) => [
  'Default',
  'Price Low→High',
  'Price High→Low',
  'Top Rated',
  'Most Popular',
]);
