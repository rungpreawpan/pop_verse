import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/constant/view_state.dart';
import 'package:tpop_platform/views/subscription/model/history_model.dart';
import 'package:tpop_platform/views/subscription/model/package_model.dart';

class HistoryController extends GetxController {
  // Lazy getters — only accessed inside try/catch after Firebase.initializeApp()
  FirebaseFirestore get _firestore => FirebaseFirestore.instance;

  FirebaseAuth get _auth => FirebaseAuth.instance;

  final RxList<HistoryModel> activeSubscriptions = <HistoryModel>[].obs;
  final RxList<HistoryModel> expiredSubscriptions = <HistoryModel>[].obs;
  final Rx<ViewState> state = ViewState.loading.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSubscriptions();
  }

  String? get _uid {
    try {
      return _auth.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  Future<void> fetchSubscriptions() async {
    try {
      state.value = ViewState.loading;
      errorMessage.value = '';
      await Future.delayed(const Duration(milliseconds: 1000));

      final uid = _uid;
      if (uid == null) {
        _loadMockData();
        return;
      }

      final snapshot = await _firestore
          .collection('users')
          .doc(uid)
          .collection('subscriptions')
          .orderBy('purchaseDate', descending: true)
          .get();

      final all = snapshot.docs
          .map((doc) => HistoryModel.fromFirestore(doc.data(), doc.id))
          .toList();

      _splitSubscriptions(all);
    } catch (e) {
      debugPrint('[History] Fetch subscriptions failed: $e');
      errorMessage.value = e.toString();
      state.value = ViewState.error;
    }
  }

  Future<bool> purchasePackage(PackageModel package) async {
    final uid = _uid;
    if (uid == null) {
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
      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'currentPackageId': package.id,
        'currentPackageName': package.nameKey,
        'currentPackagePrice': package.price,
        'subscriptionStatus': 'active',
        'subscriptionPurchaseDate': now.toIso8601String(),
        'subscriptionExpiryDate': expiryDate.toIso8601String(),
        'subscriptionDurationMonths': package.durationMonths,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      await _firestore
          .collection('users')
          .doc(uid)
          .collection('subscriptions')
          .doc(newSub.subscriptionId)
          .set(newSub.toFirestore());

      await fetchSubscriptions();
      return true;
    } catch (e) {
      debugPrint('[History] Purchase save failed: $e');
      errorMessage.value = e.toString();
      return false;
    }
  }

  Future<void> checkActiveSubscription() async {
    final uid = _uid;
    if (uid == null) return;

    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(uid)
          .collection('subscriptions')
          .where('status', isEqualTo: 'active')
          .get();

      for (final doc in snapshot.docs) {
        final expiry = DateTime.parse(doc.data()['expiryDate'] as String);
        if (DateTime.now().isAfter(expiry)) {
          await doc.reference.update({'status': 'expired'});
        }
      }
    } catch (_) {}
  }

  void _splitSubscriptions(List<HistoryModel> all) {
    activeSubscriptions.value = all.where((s) => s.isActive).toList();
    expiredSubscriptions.value = all.where((s) => !s.isActive).toList();
    final total = activeSubscriptions.length + expiredSubscriptions.length;
    state.value = total == 0 ? ViewState.empty : ViewState.success;
  }

  void _loadMockData() {
    _splitSubscriptions(HistoryModel.mockHistory());
  }
}
