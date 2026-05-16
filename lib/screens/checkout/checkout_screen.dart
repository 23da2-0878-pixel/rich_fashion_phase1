import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/shop_provider.dart';
import '../../widgets/common/app_button.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatelessWidget {
  static const routeName = '/checkout';

  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ShopProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionCard(
              title: 'Delivery Address',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Fathima Silna', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  const Text('19 Pettah Street'),
                  const Text('Colombo 02, Sri Lanka'),
                  const Text('+94 77 345 3456'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              title: 'Promo Code',
              child: Row(
                children: [
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Apply promo code',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  FilledButton(onPressed: () {}, child: const Text('Apply')),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              title: 'Order Summary',
              child: Column(
                children: [
                  ...provider.cartItems.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(item.product.imagePaths.first, width: 58, height: 58, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.product.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                                const SizedBox(height: 4),
                                Text('Qty: ${item.quantity}', style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ),
                          Text('${AppConstants.currency} ${item.total.toStringAsFixed(0)}'),
                        ],
                      ),
                    ),
                  ),
                  const Divider(height: 20),
                  _CheckoutRow(label: 'Subtotal', value: provider.subtotal),
                  const SizedBox(height: 8),
                  _CheckoutRow(label: 'Shipping', value: provider.shipping),
                  const SizedBox(height: 8),
                  const _CheckoutRow(label: 'Promo Discount', value: 0),
                  const SizedBox(height: 12),
                  _CheckoutRow(label: 'Total', value: provider.total, bold: true),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              title: 'Payment Method',
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _PaymentChip(label: 'Visa'),
                  _PaymentChip(label: 'Mastercard'),
                  _PaymentChip(label: 'Cash on Delivery'),
                ],
              ),
            ),
            const SizedBox(height: 22),
            AppButton(
              label: 'Place Order',
              onPressed: () {
                Navigator.pushReplacementNamed(context, OrderSuccessScreen.routeName);
              },
              trailing: const Icon(Icons.arrow_forward_rounded, size: 20),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock_outline_rounded, size: 16, color: AppColors.gold),
                const SizedBox(width: 6),
                Text('Secure payment • UI only', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _CheckoutRow extends StatelessWidget {
  final String label;
  final double value;
  final bool bold;

  const _CheckoutRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = (bold ? Theme.of(context).textTheme.titleMedium : Theme.of(context).textTheme.bodyLarge)?.copyWith(
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
        );

    return Row(
      children: [
        Text(label, style: style),
        const Spacer(),
        Text('${AppConstants.currency} ${value.toStringAsFixed(0)}', style: style),
      ],
    );
  }
}

class _PaymentChip extends StatelessWidget {
  final String label;

  const _PaymentChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
    );
  }
}
