import 'package:flutter/material.dart';
import 'package:hexbase_tally/core/widgets/feature_placeholder_view.dart';

/// Skeleton screen for managing products and GST HSN/SAC catalog items.
class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderView(
      title: 'Products',
      subtitle: 'Manage inventory items, HSN/SAC codes, and GST tax rates.',
      icon: Icons.inventory_2_outlined,
      actionLabel: 'New Product',
    );
  }
}
