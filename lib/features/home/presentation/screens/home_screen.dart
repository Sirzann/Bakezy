import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/category_pill.dart';
import '../../../../core/widgets/product_card.dart';
import '../../../../core/widgets/product_grid_card.dart';
import '../../../../core/widgets/toast_notification.dart';
import '../../../../shared/mock_data/products_data.dart';
import '../../../../shared/mock_data/orders_data.dart';
import '../providers/home_provider.dart';
import '../widgets/address_header.dart';
import '../widgets/filter_panel.dart';
import '../widgets/recent_orders_strip.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/sort_menu.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late TextEditingController _searchController;
  bool _isFilterExpanded = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchQuery = ref.watch(searchQueryProvider);
    final activeCategory = ref.watch(activeCategoryProvider);
    final activeFilters = ref.watch(activeFiltersProvider);
    final sortBy = ref.watch(sortByProvider);
    final viewMode = ref.watch(viewModeProvider);

    final categories = ref.watch(categoriesProvider);
    final sortOptions = ref.watch(sortOptionsProvider);

    // Filter products logic (simple mock implementation)
    final filteredProducts = mockProducts.where((product) {
      final matchesSearch = product.name.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesCategory = activeCategory == 'All' || 
          product.category.toLowerCase() == activeCategory.toLowerCase();
      // Mock filter logic
      final matchesFilters = activeFilters.isEmpty || 
          activeFilters.every((filter) => product.tags.contains(filter));
      
      return matchesSearch && matchesCategory && matchesFilters;
    }).toList();

    // Sort products logic
    filteredProducts.sort((a, b) {
      switch (sortBy) {
        case 'Price Low→High':
          return a.price.compareTo(b.price);
        case 'Price High→Low':
          return b.price.compareTo(a.price);
        case 'Top Rated':
          return b.rating.compareTo(a.rating);
        case 'Most Popular':
          // Mock popularity based on reviews
          return b.reviews.compareTo(a.reviews);
        default:
          return a.id.compareTo(b.id);
      }
    });

    final isSearchActive = searchQuery.isNotEmpty || activeFilters.isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.warmWhite,
      body: SafeArea(
        child: Column(
          children: [
            const AddressHeader(),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Good Morning, nishan! ☀️',
                            style: AppTextStyles.headlineMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'What are you craving today?',
                            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textLight),
                          ),
                          const SizedBox(height: 16),
                          SearchBarWidget(
                            controller: _searchController,
                            onChanged: (value) {
                              ref.read(searchQueryProvider.notifier).state = value;
                            },
                            onClear: () {
                              _searchController.clear();
                              ref.read(searchQueryProvider.notifier).state = '';
                            },
                            onFilterTap: () {
                              setState(() {
                                _isFilterExpanded = !_isFilterExpanded;
                              });
                            },
                          ),
                          const SizedBox(height: 8),
                          FilterPanel(
                            activeFilters: activeFilters,
                            onApply: (filters) {
                              ref.read(activeFiltersProvider.notifier).state = filters;
                            },
                            onClear: () {
                              ref.read(activeFiltersProvider.notifier).state = [];
                            },
                            isExpanded: _isFilterExpanded,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 60,
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        separatorBuilder: (context, index) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final category = categories[index];
                          String? icon;
                          switch (category) {
                            case 'All': icon = '✦'; break;
                            case 'Breads': icon = '🍞'; break;
                            case 'Pastries': icon = '🥐'; break;
                            case 'Cakes': icon = '🎂'; break;
                            case 'Cookies': icon = '🍪'; break;
                          }
                          
                          return CategoryPill(
                            label: category,
                            icon: icon,
                            isActive: activeCategory == category,
                            onTap: () {
                              ref.read(activeCategoryProvider.notifier).state = category;
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  if (!isSearchActive)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: RecentOrdersStrip(
                          orders: mockOrders,
                          onTap: (order) {
                            // Navigate to order details
                          },
                        ),
                      ),
                    ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${filteredProducts.length} items',
                            style: AppTextStyles.labelMedium.copyWith(color: AppColors.textLight),
                          ),
                          Row(
                            children: [
                              SortMenu(
                                selectedSort: sortBy,
                                onSelect: (value) {
                                  ref.read(sortByProvider.notifier).state = value;
                                },
                                options: sortOptions,
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                  ref.read(viewModeProvider.notifier).state = 
                                      viewMode == 'list' ? 'grid' : 'list';
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: AppColors.textLight.withOpacity(0.2)),
                                  ),
                                  child: Icon(
                                    viewMode == 'list' ? Icons.grid_view : Icons.view_list,
                                    color: AppColors.darkBrown,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (filteredProducts.isEmpty)
                    SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('🙈', style: TextStyle(fontSize: 64)),
                            const SizedBox(height: 16),
                            Text(
                              'No goodies found',
                              style: AppTextStyles.headlineMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Try adjusting your search or filters',
                              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textLight),
                            ),
                            const SizedBox(height: 24),
                            TextButton(
                              onPressed: () {
                                _searchController.clear();
                                ref.read(searchQueryProvider.notifier).state = '';
                                ref.read(activeFiltersProvider.notifier).state = [];
                                ref.read(activeCategoryProvider.notifier).state = 'All';
                              },
                              child: Text(
                                'Clear all',
                                style: AppTextStyles.labelLarge.copyWith(color: AppColors.terracotta),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    viewMode == 'list'
                        ? SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                final product = filteredProducts[index];
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  child: ProductCard(
                                    product: product,
                                    onTap: () {
                                      context.push('/product/${product.id}');
                                    },
                                    onQuickAdd: () {
                                      ToastNotification.show(context, 'Added ${product.name} to cart');
                                      // Add to cart logic
                                    },
                                    isFav: false, // Mock
                                    onToggleFav: () {},
                                  ),
                                );
                              },
                              childCount: filteredProducts.length,
                            ),
                          )
                        : SliverPadding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            sliver: SliverGrid(
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.75,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                              ),
                              delegate: SliverChildBuilderDelegate(
                                (context, index) {
                                  final product = filteredProducts[index];
                                  return ProductGridCard(
                                    product: product,
                                    onTap: () {
                                      context.push('/product/${product.id}');
                                    },
                                    onQuickAdd: () {
                                      ToastNotification.show(context, 'Added ${product.name} to cart');
                                    },
                                    isFav: false, // Mock
                                    onToggleFav: () {},
                                  );
                                },
                                childCount: filteredProducts.length,
                              ),
                            ),
                          ),
                  const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
