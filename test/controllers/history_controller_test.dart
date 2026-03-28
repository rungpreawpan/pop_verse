import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/view_state.dart';
import 'package:tpop_platform/views/subscription/model/history_model.dart';
import 'package:tpop_platform/views/subscription/model/package_model.dart';

/// Testable HistoryController with injected fakes.
class TestableHistoryController extends GetxController {
  final FakeFirebaseFirestore firestore;
  final MockFirebaseAuth auth;

  TestableHistoryController({
    required this.firestore,
    required this.auth,
  });

  final RxList<HistoryModel> activeSubscriptions = <HistoryModel>[].obs;
  final RxList<HistoryModel> expiredSubscriptions = <HistoryModel>[].obs;
  final Rx<ViewState> state = ViewState.loading.obs;
  final RxString errorMessage = ''.obs;

  String? get uid {
    try {
      return auth.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  Future<void> fetchSubscriptions() async {
    try {
      state.value = ViewState.loading;
      errorMessage.value = '';

      final currentUid = uid;
      if (currentUid == null) {
        _splitSubscriptions(HistoryModel.mockHistory());
        return;
      }

      final snapshot = await firestore
          .collection('users')
          .doc(currentUid)
          .collection('subscriptions')
          .orderBy('purchaseDate', descending: true)
          .get();

      final all = snapshot.docs
          .map((doc) => HistoryModel.fromFirestore(doc.data(), doc.id))
          .toList();

      _splitSubscriptions(all);
    } catch (e) {
      errorMessage.value = e.toString();
      state.value = ViewState.error;
    }
  }

  Future<bool> purchasePackage(PackageModel package) async {
    final currentUid = uid;
    if (currentUid == null) {
      errorMessage.value = 'User not signed in';
      return false;
    }

    final now = DateTime.now();
    final expiryDate = now.add(Duration(days: 30 * package.durationMonths));

    final newSub = HistoryModel(
      subscriptionId: 'sub_${now.millisecondsSinceEpoch}',
      packageId: package.id,
      packageName: package.nameKey,
      price: package.price,
      purchaseDate: now,
      expiryDate: expiryDate,
      status: SubscriptionStatus.active,
      paymentMethod: 'Credit Card',
    );

    try {
      await firestore
          .collection('users')
          .doc(currentUid)
          .collection('subscriptions')
          .doc(newSub.subscriptionId)
          .set(newSub.toFirestore());

      await fetchSubscriptions();
      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    }
  }

  void _splitSubscriptions(List<HistoryModel> all) {
    activeSubscriptions.value = all.where((s) => s.isActive).toList();
    expiredSubscriptions.value = all.where((s) => !s.isActive).toList();
    final total = activeSubscriptions.length + expiredSubscriptions.length;
    state.value = total == 0 ? ViewState.empty : ViewState.success;
  }
}

void main() {
  group('HistoryController', () {
    late FakeFirebaseFirestore fakeFirestore;
    late MockFirebaseAuth mockAuth;
    late TestableHistoryController controller;

    setUp(() {
      Get.testMode = true;
      fakeFirestore = FakeFirebaseFirestore();
    });

    tearDown(() {
      Get.reset();
    });

    group('when user is not signed in', () {
      setUp(() {
        mockAuth = MockFirebaseAuth(signedIn: false);
        controller = TestableHistoryController(
          firestore: fakeFirestore,
          auth: mockAuth,
        );
      });

      test('uid returns null', () {
        expect(controller.uid, isNull);
      });

      test('fetchSubscriptions loads mock data', () async {
        await controller.fetchSubscriptions();

        expect(controller.state.value, ViewState.success);
        expect(controller.activeSubscriptions.length, 1);
        expect(controller.expiredSubscriptions.length, 2);
      });

      test('purchasePackage returns false', () async {
        const pkg = PackageModel(
          id: 'basic',
          nameKey: 'Basic',
          descriptionKey: 'Test',
          price: 99.0,
          benefits: [],
          accentHex: '#000000',
        );

        final result = await controller.purchasePackage(pkg);
        expect(result, false);
        expect(controller.errorMessage.value, 'User not signed in');
      });
    });

    group('when user is signed in', () {
      setUp(() {
        final mockUser = MockUser(
          uid: 'test_uid_123',
          email: 'test@example.com',
          displayName: 'Test User',
        );
        mockAuth = MockFirebaseAuth(signedIn: true, mockUser: mockUser);
        controller = TestableHistoryController(
          firestore: fakeFirestore,
          auth: mockAuth,
        );
      });

      test('uid returns user uid', () {
        expect(controller.uid, 'test_uid_123');
      });

      test('fetchSubscriptions returns empty state when no data', () async {
        await controller.fetchSubscriptions();

        expect(controller.state.value, ViewState.empty);
        expect(controller.activeSubscriptions, isEmpty);
        expect(controller.expiredSubscriptions, isEmpty);
      });

      test('purchasePackage saves to Firestore and returns true', () async {
        const pkg = PackageModel(
          id: 'premium',
          nameKey: 'Premium',
          descriptionKey: 'Test',
          price: 499.0,
          benefits: [],
          accentHex: '#FFD700',
          durationMonths: 1,
        );

        final result = await controller.purchasePackage(pkg);
        expect(result, true);
        expect(controller.activeSubscriptions.length, 1);
        expect(controller.activeSubscriptions[0].packageId, 'premium');
        expect(controller.state.value, ViewState.success);
      });

      test('purchasePackage creates subscription in Firestore', () async {
        const pkg = PackageModel(
          id: 'standard',
          nameKey: 'Standard',
          descriptionKey: 'Test',
          price: 249.0,
          benefits: [],
          accentHex: '#9C4FDC',
        );

        await controller.purchasePackage(pkg);

        final snapshot = await fakeFirestore
            .collection('users')
            .doc('test_uid_123')
            .collection('subscriptions')
            .get();

        expect(snapshot.docs.length, 1);
        expect(snapshot.docs[0].data()['packageId'], 'standard');
        expect(snapshot.docs[0].data()['status'], 'active');
      });

      test('multiple purchases create separate subscription docs', () async {
        const pkg1 = PackageModel(
          id: 'basic',
          nameKey: 'Basic',
          descriptionKey: 'Test',
          price: 99.0,
          benefits: [],
          accentHex: '#29B6F6',
        );
        const pkg2 = PackageModel(
          id: 'premium',
          nameKey: 'Premium',
          descriptionKey: 'Test',
          price: 499.0,
          benefits: [],
          accentHex: '#FFD700',
        );

        await controller.purchasePackage(pkg1);
        // Small delay so millisecondsSinceEpoch is different
        await Future.delayed(const Duration(milliseconds: 10));
        await controller.purchasePackage(pkg2);

        final snapshot = await fakeFirestore
            .collection('users')
            .doc('test_uid_123')
            .collection('subscriptions')
            .get();

        expect(snapshot.docs.length, 2);
        expect(controller.activeSubscriptions.length, 2);
      });

      test('fetchSubscriptions loads data from Firestore', () async {
        final now = DateTime.now();
        // Seed Firestore directly
        await fakeFirestore
            .collection('users')
            .doc('test_uid_123')
            .collection('subscriptions')
            .doc('sub_seed')
            .set({
          'packageId': 'basic',
          'packageName': 'Basic',
          'price': 99.0,
          'purchaseDate': now.toIso8601String(),
          'expiryDate': now.add(const Duration(days: 30)).toIso8601String(),
          'status': 'active',
          'paymentMethod': 'Credit Card',
        });

        await controller.fetchSubscriptions();

        expect(controller.state.value, ViewState.success);
        expect(controller.activeSubscriptions.length, 1);
        expect(controller.activeSubscriptions[0].packageName, 'Basic');
      });
    });
  });
}
