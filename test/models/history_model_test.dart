import 'package:flutter_test/flutter_test.dart';
import 'package:tpop_platform/views/subscription/model/history_model.dart';

void main() {
  group('HistoryModel', () {
    group('isActive', () {
      test('returns true when status is active and not expired', () {
        final model = HistoryModel(
          subscriptionId: 'sub_1',
          packageId: 'premium',
          packageName: 'Premium',
          price: 499.0,
          purchaseDate: DateTime.now(),
          expiryDate: DateTime.now().add(const Duration(days: 25)),
          status: SubscriptionStatus.active,
          paymentMethod: 'Credit Card',
        );
        expect(model.isActive, true);
      });

      test('returns false when status is expired', () {
        final model = HistoryModel(
          subscriptionId: 'sub_2',
          packageId: 'basic',
          packageName: 'Basic',
          price: 99.0,
          purchaseDate: DateTime.now().subtract(const Duration(days: 35)),
          expiryDate: DateTime.now().add(const Duration(days: 5)),
          status: SubscriptionStatus.expired,
          paymentMethod: 'Credit Card',
        );
        expect(model.isActive, false);
      });

      test('returns false when status is active but date has expired', () {
        final model = HistoryModel(
          subscriptionId: 'sub_3',
          packageId: 'standard',
          packageName: 'Standard',
          price: 249.0,
          purchaseDate: DateTime.now().subtract(const Duration(days: 35)),
          expiryDate: DateTime.now().subtract(const Duration(days: 5)),
          status: SubscriptionStatus.active,
          paymentMethod: 'PromptPay',
        );
        expect(model.isActive, false);
      });
    });

    group('daysLeft', () {
      test('returns positive number for future expiry', () {
        final model = HistoryModel(
          subscriptionId: 'sub_1',
          packageId: 'premium',
          packageName: 'Premium',
          price: 499.0,
          purchaseDate: DateTime.now(),
          expiryDate: DateTime.now().add(const Duration(days: 10)),
          status: SubscriptionStatus.active,
          paymentMethod: 'Credit Card',
        );
        expect(model.daysLeft, greaterThanOrEqualTo(9));
      });

      test('returns 0 for past expiry', () {
        final model = HistoryModel(
          subscriptionId: 'sub_1',
          packageId: 'basic',
          packageName: 'Basic',
          price: 99.0,
          purchaseDate: DateTime.now().subtract(const Duration(days: 40)),
          expiryDate: DateTime.now().subtract(const Duration(days: 10)),
          status: SubscriptionStatus.expired,
          paymentMethod: 'Credit Card',
        );
        expect(model.daysLeft, 0);
      });
    });

    group('fromFirestore', () {
      test('parses complete data correctly', () {
        final now = DateTime.now();
        final expiry = now.add(const Duration(days: 30));
        final data = {
          'packageId': 'premium',
          'packageName': 'Premium',
          'price': 499,
          'purchaseDate': now.toIso8601String(),
          'expiryDate': expiry.toIso8601String(),
          'status': 'active',
          'paymentMethod': 'Credit Card',
        };

        final model = HistoryModel.fromFirestore(data, 'doc_123');

        expect(model.subscriptionId, 'doc_123');
        expect(model.packageId, 'premium');
        expect(model.packageName, 'Premium');
        expect(model.price, 499.0);
        expect(model.status, SubscriptionStatus.active);
        expect(model.paymentMethod, 'Credit Card');
      });

      test('auto-sets status to expired when expiryDate has passed', () {
        final past = DateTime.now().subtract(const Duration(days: 5));
        final data = {
          'packageId': 'basic',
          'packageName': 'Basic',
          'price': 99,
          'purchaseDate': DateTime.now().subtract(const Duration(days: 35)).toIso8601String(),
          'expiryDate': past.toIso8601String(),
          'status': 'active', // still says active in Firestore
          'paymentMethod': 'PromptPay',
        };

        final model = HistoryModel.fromFirestore(data, 'doc_456');
        expect(model.status, SubscriptionStatus.expired);
      });

      test('handles missing fields with defaults', () {
        final data = <String, dynamic>{};
        final model = HistoryModel.fromFirestore(data, 'doc_empty');

        expect(model.subscriptionId, 'doc_empty');
        expect(model.packageId, '');
        expect(model.packageName, '');
        expect(model.price, 0.0);
        expect(model.paymentMethod, 'Credit Card');
      });

      test('handles malformed date strings gracefully', () {
        final data = {
          'purchaseDate': 'not-a-date',
          'expiryDate': 'also-bad',
        };
        // Should not throw, falls back to DateTime.now()
        final model = HistoryModel.fromFirestore(data, 'doc_bad');
        expect(model.subscriptionId, 'doc_bad');
      });
    });

    group('toFirestore', () {
      test('serializes all fields correctly', () {
        final now = DateTime(2026, 3, 28, 12, 0);
        final expiry = DateTime(2026, 4, 27, 12, 0);
        final model = HistoryModel(
          subscriptionId: 'sub_1',
          packageId: 'premium',
          packageName: 'Premium',
          price: 499.0,
          purchaseDate: now,
          expiryDate: expiry,
          status: SubscriptionStatus.active,
          paymentMethod: 'Credit Card',
        );

        final map = model.toFirestore();

        expect(map['packageId'], 'premium');
        expect(map['packageName'], 'Premium');
        expect(map['price'], 499.0);
        expect(map['purchaseDate'], now.toIso8601String());
        expect(map['expiryDate'], expiry.toIso8601String());
        expect(map['status'], 'active');
        expect(map['paymentMethod'], 'Credit Card');
        // subscriptionId should not be in the map (it's the doc ID)
        expect(map.containsKey('subscriptionId'), false);
      });

      test('serializes expired status correctly', () {
        final model = HistoryModel(
          subscriptionId: 'sub_2',
          packageId: 'basic',
          packageName: 'Basic',
          price: 99.0,
          purchaseDate: DateTime.now(),
          expiryDate: DateTime.now(),
          status: SubscriptionStatus.expired,
          paymentMethod: 'PromptPay',
        );
        expect(model.toFirestore()['status'], 'expired');
      });
    });

    group('toFirestore <-> fromFirestore roundtrip', () {
      test('data survives serialization roundtrip', () {
        final now = DateTime.now();
        final expiry = now.add(const Duration(days: 30));
        final original = HistoryModel(
          subscriptionId: 'sub_rt',
          packageId: 'standard',
          packageName: 'Standard',
          price: 249.0,
          purchaseDate: now,
          expiryDate: expiry,
          status: SubscriptionStatus.active,
          paymentMethod: 'TrueMoney Wallet',
        );

        final map = original.toFirestore();
        final restored = HistoryModel.fromFirestore(map, 'sub_rt');

        expect(restored.packageId, original.packageId);
        expect(restored.packageName, original.packageName);
        expect(restored.price, original.price);
        expect(restored.status, original.status);
        expect(restored.paymentMethod, original.paymentMethod);
      });
    });

    group('mockHistory', () {
      test('returns 3 items', () {
        expect(HistoryModel.mockHistory().length, 3);
      });

      test('first item is active, rest are expired', () {
        final history = HistoryModel.mockHistory();
        expect(history[0].isActive, true);
        expect(history[1].isActive, false);
        expect(history[2].isActive, false);
      });
    });
  });
}
