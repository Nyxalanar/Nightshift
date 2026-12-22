import 'package:flutter/material.dart';
import '../monetization/entitlements.dart';
import '../monetization/purchase_service.dart';
import 'palette.dart';

class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ps = PurchaseService.instance;
    final premium = ps.products[PurchaseService.premiumId];
    final pack = ps.products[PurchaseService.hintPackId];

    return Scaffold(
      backgroundColor: Palette.bg,
      appBar: AppBar(backgroundColor: Palette.bg, title: const Text('Night Shift Pass')),
      body: ListenableBuilder(
        listenable: Entitlements.instance,
        builder: (_, __) => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('Keep the station on air 📻',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 12),
            const Text('• No ads\n• Full archive of past puzzles\n• 1 free hint every day',
                style: TextStyle(color: Colors.white70, height: 1.6)),
            const SizedBox(height: 20),
            if (Entitlements.instance.isPremium)
              const Text('You are on the Pass. Thank you! 🔥',
                  style: TextStyle(color: Palette.accent, fontSize: 18))
            else
              FilledButton(
                style: FilledButton.styleFrom(
                    backgroundColor: Palette.accent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.all(16)),
                onPressed: premium == null ? null : () => ps.buy(PurchaseService.premiumId),
                child: Text(premium == null
                    ? 'Unavailable right now'
                    : 'Subscribe • ${premium.price}/month'),
              ),
            const Divider(height: 40),
            Text('Hints in stock: ${Entitlements.instance.hints}',
                style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: pack == null ? null : () => ps.buy(PurchaseService.hintPackId),
              child: Text(pack == null ? 'Hints unavailable' : '5 hints • ${pack.price}'),
            ),
          ],
        ),
      ),
    );
  }
}
