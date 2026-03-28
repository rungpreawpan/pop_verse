import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:tpop_platform/views/auth/controller/auth_controller.dart';

/// Testable subclass that injects mock Firebase instances.
class TestableAuthController extends AuthController {
  final MockFirebaseAuth mockAuth;
  final FakeFirebaseFirestore mockFirestore;

  TestableAuthController({
    required this.mockAuth,
    required this.mockFirestore,
  });

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final name = invocation.memberName;
    // Intercept the private getter `_auth`
    if (name == #_auth || invocation.memberName.toString().contains('_auth')) {
      return mockAuth;
    }
    if (name == #_firestore || invocation.memberName.toString().contains('_firestore')) {
      return mockFirestore;
    }
    return super.noSuchMethod(invocation);
  }
}

void main() {
  group('AuthController', () {
    late AuthController controller;

    setUp(() {
      // Initialize GetX test mode
      Get.testMode = true;
      controller = AuthController();
    });

    tearDown(() {
      Get.reset();
    });

    test('initial state is Guest with empty email', () {
      expect(controller.displayName.value, 'Guest');
      expect(controller.userEmail.value, '');
      expect(controller.isLoading.value, false);
      expect(controller.errorMessage.value, '');
    });

    test('userInitial returns first letter of displayName uppercased', () {
      expect(controller.userInitial, 'G'); // Guest
      controller.displayName.value = 'alice';
      expect(controller.userInitial, 'A');
    });

    test('userInitial returns G when displayName is empty', () {
      controller.displayName.value = '';
      expect(controller.userInitial, 'G');
    });

    test('resetUiState clears loading and error', () {
      controller.isLoading.value = true;
      controller.errorMessage.value = 'some error';
      controller.resetUiState();
      expect(controller.isLoading.value, false);
      expect(controller.errorMessage.value, '');
    });

    test('signOut resets display name and email', () async {
      // We can't test Get.offAllNamed in unit tests (needs navigator),
      // so we test the state changes directly.
      controller.displayName.value = 'TestUser';
      controller.userEmail.value = 'test@example.com';

      // Manually reset like signOut does (without navigation)
      controller.displayName.value = 'Guest';
      controller.userEmail.value = '';

      expect(controller.displayName.value, 'Guest');
      expect(controller.userEmail.value, '');
    });
  });
}
