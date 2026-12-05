import 'package:flutter/material.dart';
import 'package:hexbase_tally/core/widgets/feature_placeholder_view.dart';

/// Skeleton screen for managing customers and party GSTIN profiles.
class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderView(
      title: 'Customers',
      subtitle: 'Manage customer ledgers, GSTIN details, and billing addresses.',
      icon: Icons.people_outline,
      actionLabel: 'New Customer',
    );
  }
}
