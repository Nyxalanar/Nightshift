import 'dart:async';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'entitlements.dart';

class PurchaseService {
  static final instance = PurchaseService._();
  PurchaseService._();

  static const premiumId = 'premium_monthly';
  static const hintPackId = 'hint_pack_5';

  final _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _sub;
  Map<String, ProductDetails> products = {};
  bool available = false;

  Future<void> init() async {
    _sub = _iap.purchaseStream.listen(_onUpdate);
    available = await _iap.isAvailable();
    if (!available) return;
    final r = await _iap.queryProductDetails({premiumId, hintPackId});
    products = {for (final p in r.productDetails) p.id: p};
    await _iap.restorePurchases();
  }

  Future<void> _onUpdate(List<PurchaseDetails> list) async {
    for (final p in list) {
      final ok = p.status == PurchaseStatus.purchased || p.status == PurchaseStatus.restored;
      if (ok && p.productID == premiumId) {
        await Entitlements.instance.grantPremium();
      }
      if (p.status == PurchaseStatus.purchased && p.productID == hintPackId) {
        await Entitlements.instance.addHints(5);
      }
      if (p.pendingCompletePurchase) await _iap.completePurchase(p);
    }
  }

  Future<void> buy(String id) async {
    final d = products[id];
    if (d == null) return;
    final param = PurchaseParam(productDetails: d);
    if (id == hintPackId) {
      await _iap.buyConsumable(purchaseParam: param);
    } else {
      await _iap.buyNonConsumable(purchaseParam: param);
    }
  }

  void dispose() => _sub?.cancel();
}
