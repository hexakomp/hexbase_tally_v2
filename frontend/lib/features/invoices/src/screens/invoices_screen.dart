import 'package:flutter/material.dart';
import 'package:hexbase_tally/core/widgets/feature_placeholder_view.dart';

/// Skeleton screen for managing GST invoices and billing records.
class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderView(
      title: 'Invoices',
      subtitle: 'Create, preview, and track GST-compliant tax invoices.',
      icon: Icons.receipt_long_outlined,
      actionLabel: 'New Invoice',
    );
  }
}
