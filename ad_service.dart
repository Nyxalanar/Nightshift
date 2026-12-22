import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'entitlements.dart';

class AdService {
  static final instance = AdService._();
  AdService._();

  // TEST ID. Replace with your own ad unit before release.
  static const _interstitialId = 'ca-app-pub-3940256099942544/1033173712';
  InterstitialAd? _ad;

  Future<void> init() async {
    await MobileAds.instance.initialize();
    _load();
  }

  void _load() {
    InterstitialAd.load(
      adUnitId: _interstitialId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => _ad = ad,
        onAdFailedToLoad: (_) => _ad = null,
      ),
    );
  }

  void showIfAllowed() {
    if (Entitlements.instance.isPremium) return;
    final ad = _ad;
    if (ad == null) return;
    _ad = null;
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) { a.dispose(); _load(); },
      onAdFailedToShowFullScreenContent: (a, e) { a.dispose(); _load(); },
    );
    ad.show();
  }
}
