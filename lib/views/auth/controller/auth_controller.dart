import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../constant/app_routes.dart';

class AuthController extends GetxController {
  FirebaseAuth get _auth => FirebaseAuth.instance;
  FirebaseFirestore get _firestore => FirebaseFirestore.instance;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  final RxString displayName = 'Guest'.obs;
  final RxString userEmail = ''.obs;

  void resetUiState() {
    isLoading.value = false;
    errorMessage.value = '';
  }

  String get userInitial =>
      displayName.value.isNotEmpty ? displayName.value[0].toUpperCase() : 'G';

  @override
  void onInit() {
    super.onInit();
    _loadPersistedUser();
  }

  /// Loads user data from Firebase into Rx values.
  /// Does NOT navigate — navigation is handled by [main] before app launch.
  Future<void> _loadPersistedUser() async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        displayName.value = user.displayName ?? user.email ?? 'User';
        userEmail.value = user.email ?? '';
      }
    } catch (_) {}
  }

  Future<bool> signIn(String email, String password) async {
    resetUiState();
    isLoading.value = true;
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      ).timeout(const Duration(seconds: 15));
      final user = cred.user;
      final resolvedName = user?.displayName ?? user?.email ?? 'User';
      final resolvedEmail = user?.email ?? email;
      displayName.value = resolvedName;
      userEmail.value = resolvedEmail;
      if (user != null) {
        await _safeUpsertUserProfile(
          uid: user.uid,
          name: resolvedName,
          email: resolvedEmail,
        );
      }
      return true;
    } on TimeoutException {
      errorMessage.value = 'auth_error_too_many_requests'.tr;
      return false;
    } on FirebaseAuthException catch (e) {
      errorMessage.value = _mapError(e.code);
      return false;
    } catch (_) {
      errorMessage.value = 'error'.tr;
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    resetUiState();
    isLoading.value = true;
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      ).timeout(const Duration(seconds: 15));
      final user = cred.user;
      await user?.updateDisplayName(name);
      displayName.value = name;
      userEmail.value = email;
      if (user != null) {
        await _safeUpsertUserProfile(
          uid: user.uid,
          name: name,
          email: email,
          isNewUser: true,
        );
      }
      return true;
    } on TimeoutException {
      errorMessage.value = 'auth_error_too_many_requests'.tr;
      return false;
    } on FirebaseAuthException catch (e) {
      errorMessage.value = _mapError(e.code);
      return false;
    } catch (_) {
      errorMessage.value = 'error'.tr;
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (_) {}
    displayName.value = 'Guest';
    userEmail.value = '';
    Get.offAllNamed(AppRoutes.login);
  }

  Future<void> _upsertUserProfile({
    required String uid,
    required String name,
    required String email,
    bool isNewUser = false,
  }) async {
    final now = FieldValue.serverTimestamp();
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'updatedAt': now,
      if (isNewUser) 'createdAt': now,
    }, SetOptions(merge: true));
  }

  Future<void> _safeUpsertUserProfile({
    required String uid,
    required String name,
    required String email,
    bool isNewUser = false,
  }) async {
    try {
      await _upsertUserProfile(
        uid: uid,
        name: name,
        email: email,
        isNewUser: isNewUser,
      );
    } catch (e) {
      debugPrint('[Auth] User profile sync failed: $e');
    }
  }

  String _mapError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'auth_error_user_not_found'.tr;
      case 'wrong-password':
      case 'invalid-credential':
        return 'auth_error_wrong_password'.tr;
      case 'email-already-in-use':
        return 'auth_error_email_in_use'.tr;
      case 'invalid-email':
        return 'auth_error_invalid_email'.tr;
      case 'weak-password':
        return 'auth_error_weak_password'.tr;
      case 'too-many-requests':
        return 'auth_error_too_many_requests'.tr;
      default:
        return 'error'.tr;
    }
  }
}
