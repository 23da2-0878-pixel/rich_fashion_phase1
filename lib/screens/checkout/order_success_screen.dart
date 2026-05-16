import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/shop_provider.dart';
import '../../widgets/common/app_button.dart';
import '../home/main_shell.dart';

class OrderSuccessScreen extends StatelessWidget {
  static const routeName = '/order-success';

  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 48,
                backgroundColor: Colors.green.shade50,
                child: Icon(Icons.check_circle_rounded, size: 58, color: Colors.green.shade700),
              ),
              const SizedBox(height: 22),
              Text('Order Placed Successfully', style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
              const SizedBox(height: 10),
              Text(
                'Your order has been confirmed. This checkout flow is UI-only for Phase 1.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
              AppButton(
                label: 'Back to Home',
                onPressed: () {
                  context.read<ShopProvider>().clearCart();
                  Navigator.pushNamedAndRemoveUntil(context, MainShell.routeName, (_) => false);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
