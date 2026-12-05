import 'package:kasirku/models/product_model.dart';
import 'package:kasirku/pages/cart.dart';
import 'package:kasirku/components/produk.dart';
import 'package:kasirku/providers/cart_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:kasirku/colors.dart';
import 'package:kasirku/components/components.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

class CatalogPage extends StatefulWidget {
  const new({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final searchController = TextEditingController();

  final List<ProductModel> products = [
    ProductModel(
      id: 'PRD-001',
      image: 'https://ui-avatars.com/api/?name=Kopi+Aren&background=random',
      name: 'Kopi Aren',
      price: 25000,
      unit: 'Cup',
    ),
    ProductModel(
      id: 'PRD-002',
      image: 'https://ui-avatars.com/api/?name=Kopi+Susu&background=random',
      name: 'Kopi Susu',
      price: 15000,
      unit: 'Gelas',
    ),
    ProductModel(
      id: 'PRD-003',
      image: 'https://ui-avatars.com/api/?name=Teh+Tarik&background=random',
      name: 'Teh Tarik',
      price: 15000,
      unit: 'Gelas',
    ),
    ProductModel(
      id: 'PRD-004',
      image: 'https://ui-avatars.com/api/?name=Coklat+Panas&background=random',
      name: 'Coklat Panas',
      price: 16000,
      unit: 'Gelas',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Kasir')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: RegularFormInput(
              controller: searchController,
              hintText: 'Pencarian',
              icon: Icon(LucideIcons.search, size: 22),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 100),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3 / 4,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return CardProduct(
                  data: product,
                  qty: cart.productQty(product.id),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: cart.items.isEmpty
          ? null
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CartPage()),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 24),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      spacing: 16,
                      children: [
                        Icon(LucideIcons.shoppingCart, color: AppColors.white),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RegularText.semiBold(
                                '${cart.items.length} Barang',
                                color: AppColors.white,
                              ),
                              RegularText.semiBold(
                                NumberFormat.currency(
                                  locale: 'id',
                                  symbol: 'Rp ',
                                ).format(cart.totalPrice),
                                color: AppColors.white,
                              ),
                            ],
                          ),
                        ),
                        Icon(LucideIcons.chevronRight, color: AppColors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
