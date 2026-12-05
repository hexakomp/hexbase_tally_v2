import 'package:flutter/material.dart';
import 'package:hexbase_tally/core/widgets/feature_placeholder_view.dart';

/// Skeleton screen for managing sales and purchase orders.
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderView(
      title: 'Orders',
      subtitle: 'Track sales orders, purchase orders, and fulfillment status.',
      icon: Icons.shopping_cart_outlined,
      actionLabel: 'New Order',
    );
  }
}
