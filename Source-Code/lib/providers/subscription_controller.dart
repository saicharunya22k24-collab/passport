import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/subscription_plan.dart';

class SubscriptionController extends ChangeNotifier {
  SubscriptionController({
    SubscriptionStatus initialStatus = SubscriptionStatus.free,
  }) : _status = initialStatus;

  static const _tierKey = 'sub_tier';
  static const _purchasedAtKey = 'sub_purchased_at';
  static const _expiresAtKey = 'sub_expires_at';
  static const _autoRenewKey = 'sub_auto_renew';

  SubscriptionStatus _status;
  bool _isProcessing = false;

  SubscriptionStatus get status => _status;
  bool get isPremium => _status.isActive;
  bool get isProcessing => _isProcessing;

  static Future<SubscriptionStatus> loadSavedStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final tier = SubscriptionTier.fromId(prefs.getString(_tierKey));
    if (!tier.isPaid) return SubscriptionStatus.free;

    final purchasedRaw = prefs.getString(_purchasedAtKey);
    final expiresRaw = prefs.getString(_expiresAtKey);
    final autoRenew = prefs.getBool(_autoRenewKey) ?? false;

    final status = SubscriptionStatus(
      tier: tier,
      purchasedAt: purchasedRaw != null ? DateTime.tryParse(purchasedRaw) : null,
      expiresAt: expiresRaw != null ? DateTime.tryParse(expiresRaw) : null,
      autoRenew: autoRenew,
    );

    return status.isActive ? status : SubscriptionStatus.free;
  }

  Future<bool> purchase(SubscriptionPlan plan) async {
    if (_isProcessing) return false;
    _isProcessing = true;
    notifyListeners();

    try {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      final now = DateTime.now();
      final expiresAt = now.add(Duration(days: plan.durationDays));

      _status = SubscriptionStatus(
        tier: plan.tier,
        purchasedAt: now,
        expiresAt: expiresAt,
        autoRenew: true,
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tierKey, plan.tier.id);
      await prefs.setString(_purchasedAtKey, now.toIso8601String());
      await prefs.setString(_expiresAtKey, expiresAt.toIso8601String());
      await prefs.setBool(_autoRenewKey, true);
      return true;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  Future<bool> restorePurchase() async {
    if (_isProcessing) return false;
    _isProcessing = true;
    notifyListeners();

    try {
      final loaded = await loadSavedStatus();
      _status = loaded;
      return loaded.isActive;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  Future<void> cancelSubscription() async {
    _status = SubscriptionStatus.free;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tierKey);
    await prefs.remove(_purchasedAtKey);
    await prefs.remove(_expiresAtKey);
    await prefs.remove(_autoRenewKey);
  }
}

class SubscriptionScope extends InheritedNotifier<SubscriptionController> {
  const SubscriptionScope({
    super.key,
    required SubscriptionController controller,
    required super.child,
  }) : super(notifier: controller);

  static SubscriptionController of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<SubscriptionScope>();
    assert(scope != null, 'No SubscriptionScope found in context.');
    return scope!.notifier!;
  }

  static SubscriptionController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<SubscriptionScope>()
        ?.notifier;
  }
}
