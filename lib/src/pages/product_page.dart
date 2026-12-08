
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_id_app/src/pages/product_details_page.dart';

import '../controllers/product_controller.dart';
import '../widgets/product_card.dart';


class ProductListPage extends StatefulWidget {
  final String? categorySlug;
  final String? categoryName;

  const ProductListPage({
    super.key,
    this.categorySlug,
    this.categoryName,
  });

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final ProductController controller = Get.find();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final slug = widget.categorySlug;

      if (slug != null && slug.isNotEmpty) {
        controller.fetchProductsByCategory(slug);
      } else {
        controller.fetchProducts();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F7FC),

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        title: Text(widget.categoryName ?? 'All Products'),
        actions: [
          IconButton(
            onPressed: () {
              if (widget.categorySlug != null) {
                controller.fetchProductsByCategory(
                  widget.categorySlug!,
                );
              } else {
                controller.fetchProducts();
              }
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: Column(
        children: [
          // Category Filter
          SizedBox(
            height: 65,

            child: Obx(
              () => ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 12,
                ),

                children: [
                  _filterChip('All', '', widget.categorySlug == null),

                  ...controller.categories.map((category) {
                    return _filterChip(
                      category.name,
                      category.slug,
                      widget.categorySlug == category.slug,
                    );
                  }),
                ],
              ),
            ),
          ),

          // Products
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (controller.errorMessage.value.isNotEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Something went wrong!'),
                      ElevatedButton(
                        onPressed: () {
                          if (controller.selectedCategory.value.isEmpty) {
                            controller.fetchProducts();
                          } else {
                            controller.fetchProductsByCategory(
                              controller.selectedCategory.value,
                            );
                          }
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              if (controller.products.isEmpty) {
                return const Center(
                  child: Text('No Products Found'),
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.all(15),
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: controller.products.length,

                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.68,
                ),

                itemBuilder: (context, index) {
                  final product = controller.products[index];

                  return ProductCard(
                    product: product,

                    onTap: () {
                      controller.fetchSingleProduct(product.id);

                      Get.to(
                        () => ProductDetailsPage(
                          productId: product.id,
                        ),
                      );
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(
    String name,
    String slug,
    bool selected,
  ) {
    return GestureDetector(
      onTap: () {
        if (slug.isEmpty) {
          controller.fetchProducts();
        } else {
          controller.fetchProductsByCategory(slug);
        }
      },

      child: Container(
        margin: const EdgeInsets.only(right: 9),

        padding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 9,
        ),

        decoration: BoxDecoration(
          color: selected
              ? Colors.deepPurple
              : Colors.white,
          borderRadius: BorderRadius.circular(25),
        ),

        child: Center(
          child: Text(
            name,
            style: TextStyle(
              color: selected ? Colors.white : Colors.black87,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
