enum SubscriptionTier {
  free('free'),
  monthly('monthly'),
  yearly('yearly');

  const SubscriptionTier(this.id);

  final String id;

  static SubscriptionTier fromId(String? id) {
    return SubscriptionTier.values.firstWhere(
      (tier) => tier.id == id,
      orElse: () => SubscriptionTier.free,
    );
  }

  bool get isPaid => this != SubscriptionTier.free;
}

class SubscriptionPlan {
  const SubscriptionPlan({
    required this.tier,
    required this.priceLabel,
    required this.monthlyEquivalent,
    required this.durationDays,
    this.savingsLabel,
    this.isPopular = false,
  });

  final SubscriptionTier tier;
  final String priceLabel;
  final String monthlyEquivalent;
  final int durationDays;
  final String? savingsLabel;
  final bool isPopular;

  static const monthly = SubscriptionPlan(
    tier: SubscriptionTier.monthly,
    priceLabel: '₹149',
    monthlyEquivalent: '₹149/mo',
    durationDays: 30,
  );

  static const yearly = SubscriptionPlan(
    tier: SubscriptionTier.yearly,
    priceLabel: '₹1,199',
    monthlyEquivalent: '₹100/mo',
    durationDays: 365,
    savingsLabel: 'SAVE 33%',
    isPopular: true,
  );

  static const paidPlans = <SubscriptionPlan>[yearly, monthly];

  static SubscriptionPlan? forTier(SubscriptionTier tier) {
    return switch (tier) {
      SubscriptionTier.monthly => monthly,
      SubscriptionTier.yearly => yearly,
      SubscriptionTier.free => null,
    };
  }
}

class SubscriptionStatus {
  const SubscriptionStatus({
    required this.tier,
    this.purchasedAt,
    this.expiresAt,
    this.autoRenew = false,
  });

  static const free = SubscriptionStatus(tier: SubscriptionTier.free);

  final SubscriptionTier tier;
  final DateTime? purchasedAt;
  final DateTime? expiresAt;
  final bool autoRenew;

  bool get isActive {
    if (!tier.isPaid) return false;
    final expiry = expiresAt;
    if (expiry == null) return false;
    return expiry.isAfter(DateTime.now());
  }

  SubscriptionStatus copyWith({
    SubscriptionTier? tier,
    DateTime? purchasedAt,
    DateTime? expiresAt,
    bool? autoRenew,
  }) {
    return SubscriptionStatus(
      tier: tier ?? this.tier,
      purchasedAt: purchasedAt ?? this.purchasedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      autoRenew: autoRenew ?? this.autoRenew,
    );
  }
}
