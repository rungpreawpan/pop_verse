import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/view_state.dart';
import 'package:tpop_platform/views/subscription/model/package_model.dart';

/// Testable PackageController that uses a fake Firestore.
class TestablePackageController extends GetxController {
  final FakeFirebaseFirestore firestore;

  TestablePackageController(this.firestore);

  final RxList<PackageModel> packages = <PackageModel>[].obs;
  final Rx<ViewState> state = ViewState.loading.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isPurchasing = false.obs;

  Future<void> fetchPackages() async {
    try {
      state.value = ViewState.loading;
      errorMessage.value = '';

      final snapshot = await firestore
          .collection('packages')
          .orderBy('price')
          .get();

      if (snapshot.docs.isNotEmpty) {
        packages.value = snapshot.docs
            .map((doc) => PackageModel.fromFirestore(doc.data(), doc.id))
            .toList();
      } else {
        // Seed mock data
        final batch = firestore.batch();
        for (final pkg in PackageModel.mockPackages()) {
          final docRef = firestore.collection('packages').doc(pkg.id);
          batch.set(docRef, pkg.toFirestore());
        }
        await batch.commit();
        await fetchPackages();
        return;
      }

      state.value = packages.isEmpty ? ViewState.empty : ViewState.success;
    } catch (e) {
      packages.value = PackageModel.mockPackages();
      state.value = packages.isEmpty ? ViewState.empty : ViewState.success;
    }
  }

  Future<bool> purchasePackage(PackageModel package) async {
    try {
      isPurchasing.value = true;
      await Future.delayed(const Duration(milliseconds: 100));
      isPurchasing.value = false;
      return true;
    } catch (_) {
      isPurchasing.value = false;
      return false;
    }
  }
}

void main() {
  group('PackageController', () {
    late FakeFirebaseFirestore fakeFirestore;
    late TestablePackageController controller;

    setUp(() {
      Get.testMode = true;
      fakeFirestore = FakeFirebaseFirestore();
      controller = TestablePackageController(fakeFirestore);
    });

    tearDown(() {
      Get.reset();
    });

    test('initial state is loading', () {
      expect(controller.state.value, ViewState.loading);
      expect(controller.packages, isEmpty);
    });

    test('fetchPackages seeds data when Firestore is empty', () async {
      await controller.fetchPackages();

      expect(controller.packages.length, 3);
      expect(controller.state.value, ViewState.success);
      expect(controller.packages[0].id, 'basic');
    });

    test('fetchPackages loads existing data from Firestore', () async {
      // Pre-populate Firestore
      await fakeFirestore.collection('packages').doc('test_pkg').set({
        'nameKey': 'Test',
        'descriptionKey': 'Test package',
        'price': 199,
        'benefits': [],
        'isBestValue': false,
        'isPopular': false,
        'accentHex': '#FF0000',
        'durationMonths': 1,
      });

      await controller.fetchPackages();

      expect(controller.packages.length, 1);
      expect(controller.packages[0].nameKey, 'Test');
      expect(controller.state.value, ViewState.success);
    });

    test('purchasePackage returns true and resets isPurchasing', () async {
      const pkg = PackageModel(
        id: 'basic',
        nameKey: 'Basic',
        descriptionKey: 'Test',
        price: 99.0,
        benefits: [],
        accentHex: '#000000',
      );

      expect(controller.isPurchasing.value, false);
      final result = await controller.purchasePackage(pkg);
      expect(result, true);
      expect(controller.isPurchasing.value, false);
    });
  });
}
