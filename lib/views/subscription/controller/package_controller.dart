import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/view_state.dart';
import 'package:tpop_platform/views/subscription/model/package_model.dart';

class PackageController extends GetxController {
  FirebaseFirestore get _firestore => FirebaseFirestore.instance;

  final RxList<PackageModel> packages = <PackageModel>[].obs;
  final Rx<ViewState> state = ViewState.loading.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isPurchasing = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPackages();
  }

  Future<void> fetchPackages() async {
    try {
      state.value = ViewState.loading;
      errorMessage.value = '';

      final snapshot = await _firestore
          .collection('packages')
          .orderBy('price')
          .get();

      if (snapshot.docs.isNotEmpty) {
        packages.value = snapshot.docs
            .map((doc) => PackageModel.fromFirestore(doc.data(), doc.id))
            .toList();
        debugPrint('[Packages] Loaded ${packages.length} from Firestore');
      } else {
        debugPrint('[Packages] Firestore empty, seeding...');
        await _seedPackages();
        return;
      }

      state.value = packages.isEmpty ? ViewState.empty : ViewState.success;
    } catch (e) {
      debugPrint('[Packages] Firestore error: $e — using mock data');
      packages.value = PackageModel.mockPackages();
      state.value = packages.isEmpty ? ViewState.empty : ViewState.success;
    }
  }

  Future<void> _seedPackages() async {
    final batch = _firestore.batch();
    for (final pkg in PackageModel.mockPackages()) {
      final docRef = _firestore.collection('packages').doc(pkg.id);
      batch.set(docRef, pkg.toFirestore());
    }
    await batch.commit();
    debugPrint('[Packages] Seeded ${PackageModel.mockPackages().length} packages');
    await fetchPackages();
  }

  Future<bool> purchasePackage(PackageModel package) async {
    try {
      isPurchasing.value = true;
      await Future.delayed(const Duration(milliseconds: 1500));
      isPurchasing.value = false;
      return true;
    } catch (_) {
      isPurchasing.value = false;
      return false;
    }
  }
}
