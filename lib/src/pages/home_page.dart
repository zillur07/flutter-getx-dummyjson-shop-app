import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_id_app/src/pages/product_details_page.dart';
import 'package:product_id_app/src/pages/product_page.dart';

import '../controllers/product_controller.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final ProductController controller = Get.find();

  final Color primaryColor = const Color(0xff6C4CEB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7FC),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await controller.fetchCategories();
            await controller.fetchProducts();
          },

          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),

            slivers: [
              // Header
              SliverToBoxAdapter(child: _header()),

              // Search
              SliverToBoxAdapter(child: _searchBar()),

              // Banner
              SliverToBoxAdapter(child: _banner()),

              // Category Title
              SliverToBoxAdapter(
                child: _sectionTitle(
                  'Categories',
                  'Explore product categories',
                ),
              ),

              // Categories
              SliverToBoxAdapter(child: _categories()),

              // Featured Products Title
              SliverToBoxAdapter(
                child: _sectionTitle(
                  'Featured Products',
                  'Discover our popular products',
                  showViewAll: true,
                ),
              ),

              // Featured Products
              Obx(() {
                if (controller.isLoading.value) {
                  return const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  );
                }

                if (controller.errorMessage.value.isNotEmpty) {
                  return SliverToBoxAdapter(child: _errorWidget());
                }

                if (controller.products.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: Center(child: Text('No products found')),
                  );
                }

                // Home page এ প্রথম 6টি Product
                final items = controller.products.take(6).toList();

                return SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  sliver: SliverGrid.builder(
                    itemCount: items.length,

                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.68,
                        ),

                    itemBuilder: (context, index) {
                      final product = items[index];

                      return ProductCard(
                        product: product,

                        onTap: () {
                          controller.fetchSingleProduct(product.id);

                          Get.to(
                            () => ProductDetailsPage(productId: product.id),
                          );
                        },
                      );
                    },
                  ),
                );
              }),

              const SliverToBoxAdapter(child: SizedBox(height: 25)),
            ],
          ),
        ),
      ),
    );
  }

  // Header
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 18),

      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,

            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(15),
            ),

            child: const Icon(
              Icons.shopping_bag_outlined,
              color: Colors.white,
              size: 27,
            ),
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome Back!',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),

                SizedBox(height: 3),

                Text(
                  'Find Your Products',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const Icon(Icons.notifications_none, size: 28),
        ],
      ),
    );
  }

  // Search Bar
  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),

      child: Container(
        height: 52,

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),

        child: const TextField(
          decoration: InputDecoration(
            hintText: 'Search your favorite products...',
            prefixIcon: Icon(Icons.search, color: Color(0xff6C4CEB)),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }

  // Banner
  Widget _banner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 22, 20, 5),
      height: 155,

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xff7657EE), Color(0xff4830B9)],
        ),
        borderRadius: BorderRadius.circular(22),
      ),

      child: Stack(
        children: [
          Positioned(
            right: -15,
            top: -15,
            child: Icon(
              Icons.shopping_bag,
              size: 150,
              color: Colors.white.withOpacity(0.10),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                const Text(
                  'Special Collection',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),

                const SizedBox(height: 7),

                const Text(
                  'Discover Your Style',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Explore Now  →',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Section Title
  Widget _sectionTitle(
    String title,
    String subtitle, {
    bool showViewAll = false,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 23, 20, 14),

      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),

          if (showViewAll)
            TextButton(
              onPressed: () {
                Get.to(() => ProductListPage());
              },

              child: const Text(
                'View All',
                style: TextStyle(color: Color(0xff6C4CEB)),
              ),
            ),
        ],
      ),
    );
  }

  // Category List
  Widget _categories() {
    return Obx(() {
      if (controller.isCategoryLoading.value && controller.categories.isEmpty) {
        return const SizedBox(
          height: 75,
          child: Center(child: CircularProgressIndicator()),
        );
      }

      if (controller.categories.isEmpty) {
        return const Padding(
          padding: EdgeInsets.all(15),
          child: Text('Categories unavailable'),
        );
      }

      return SizedBox(
        height: 105,

        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          itemCount: controller.categories.length,

          itemBuilder: (context, index) {
            final category = controller.categories[index];

            return GestureDetector(
              onTap: () {
                Get.to(
                  () => ProductListPage(
                    categorySlug: category.slug,
                    categoryName: category.name,
                  ),
                );
              },

              child: Container(
                width: 90,
                margin: const EdgeInsets.symmetric(horizontal: 5),

                child: Column(
                  children: [
                    Container(
                      height: 62,
                      width: 62,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Icon(
                        _categoryIcon(category.slug),
                        color: primaryColor,
                        size: 28,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      category.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }

  IconData _categoryIcon(String slug) {
    switch (slug) {
      case 'beauty':
        return Icons.face_retouching_natural;
      case 'fragrances':
        return Icons.spa_outlined;
      case 'furniture':
        return Icons.chair_outlined;
      case 'groceries':
        return Icons.local_grocery_store_outlined;
      case 'smartphones':
        return Icons.smartphone;
      case 'laptops':
        return Icons.laptop_mac;
      case 'mens-shirts':
      case 'womens-dresses':
        return Icons.checkroom;
      default:
        return Icons.category_outlined;
    }
  }

  Widget _errorWidget() {
    return Center(
      child: Column(
        children: [
          const Text('Unable to load products'),
          TextButton(
            onPressed: controller.fetchProducts,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
