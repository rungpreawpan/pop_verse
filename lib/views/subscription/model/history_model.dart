import '../../../utils/date_formatter.dart';

enum SubscriptionStatus { active, expired }

class HistoryModel {
  final String subscriptionId;
  final String packageId;
  final String packageName;
  final double price;
  final DateTime purchaseDate;
  final DateTime expiryDate;
  final SubscriptionStatus status;
  final String paymentMethod;

  HistoryModel({
    required this.subscriptionId,
    required this.packageId,
    required this.packageName,
    required this.price,
    required this.purchaseDate,
    required this.expiryDate,
    required this.status,
    required this.paymentMethod,
  });

  bool get isActive => status == SubscriptionStatus.active && !DateFormatter.isExpired(expiryDate);
  int get daysLeft => DateFormatter.daysLeft(expiryDate);

  factory HistoryModel.fromFirestore(Map<String, dynamic> data, String docId) {
    final now = DateTime.now();
    final expiryDate = DateTime.tryParse(data['expiryDate'] as String? ?? '') ?? now;
    final purchaseDate = DateTime.tryParse(data['purchaseDate'] as String? ?? '') ?? now;
    final statusStr = data['status'] as String? ?? 'expired';
    final autoStatus = DateFormatter.isExpired(expiryDate)
        ? SubscriptionStatus.expired
        : (statusStr == 'active' ? SubscriptionStatus.active : SubscriptionStatus.expired);

    return HistoryModel(
      subscriptionId: docId,
      packageId: data['packageId'] as String? ?? '',
      packageName: data['packageName'] as String? ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      purchaseDate: purchaseDate,
      expiryDate: expiryDate,
      status: autoStatus,
      paymentMethod: data['paymentMethod'] as String? ?? 'Credit Card',
    );
  }

  Map<String, dynamic> toFirestore() => {
        'packageId': packageId,
        'packageName': packageName,
        'price': price,
        'purchaseDate': purchaseDate.toIso8601String(),
        'expiryDate': expiryDate.toIso8601String(),
        'status': status == SubscriptionStatus.active ? 'active' : 'expired',
        'paymentMethod': paymentMethod,
      };

  static List<HistoryModel> mockHistory() {
    final now = DateTime.now();
    return [
      HistoryModel(
        subscriptionId: 'sub_001',
        packageId: 'premium',
        packageName: 'Premium',
        price: 499,
        purchaseDate: now.subtract(const Duration(days: 5)),
        expiryDate: now.add(const Duration(days: 25)),
        status: SubscriptionStatus.active,
        paymentMethod: 'Credit Card',
      ),
      HistoryModel(
        subscriptionId: 'sub_002',
        packageId: 'standard',
        packageName: 'Standard',
        price: 249,
        purchaseDate: now.subtract(const Duration(days: 35)),
        expiryDate: now.subtract(const Duration(days: 5)),
        status: SubscriptionStatus.expired,
        paymentMethod: 'PromptPay',
      ),
      HistoryModel(
        subscriptionId: 'sub_003',
        packageId: 'basic',
        packageName: 'Basic',
        price: 99,
        purchaseDate: now.subtract(const Duration(days: 65)),
        expiryDate: now.subtract(const Duration(days: 35)),
        status: SubscriptionStatus.expired,
        paymentMethod: 'TrueMoney Wallet',
      ),
    ];
  }
}
