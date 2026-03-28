import 'package:flutter_test/flutter_test.dart';
import 'package:tpop_platform/views/subscription/model/package_model.dart';

void main() {
  group('PackageModel', () {
    group('fromFirestore', () {
      test('parses complete Firestore data correctly', () {
        final data = {
          'nameKey': 'Premium',
          'descriptionKey': 'The ultimate experience',
          'price': 499,
          'benefits': [
            {'iconKey': '🎵', 'labelKey': 'benefit_all_artists'},
            {'iconKey': '🔊', 'labelKey': 'benefit_hd'},
          ],
          'isBestValue': true,
          'isPopular': false,
          'accentHex': '#FFD700',
          'durationMonths': 3,
        };

        final model = PackageModel.fromFirestore(data, 'premium');

        expect(model.id, 'premium');
        expect(model.nameKey, 'Premium');
        expect(model.descriptionKey, 'The ultimate experience');
        expect(model.price, 499.0);
        expect(model.benefits.length, 2);
        expect(model.benefits[0].iconKey, '🎵');
        expect(model.benefits[0].labelKey, 'benefit_all_artists');
        expect(model.isBestValue, true);
        expect(model.isPopular, false);
        expect(model.accentHex, '#FFD700');
        expect(model.durationMonths, 3);
      });

      test('handles missing fields with defaults', () {
        final data = <String, dynamic>{};
        final model = PackageModel.fromFirestore(data, 'test_id');

        expect(model.id, 'test_id');
        expect(model.nameKey, '');
        expect(model.descriptionKey, '');
        expect(model.price, 0.0);
        expect(model.benefits, isEmpty);
        expect(model.isBestValue, false);
        expect(model.isPopular, false);
        expect(model.accentHex, '#FFFFFF');
        expect(model.durationMonths, 1);
      });

      test('handles null benefits list', () {
        final data = {'benefits': null};
        final model = PackageModel.fromFirestore(data, 'id');
        expect(model.benefits, isEmpty);
      });

      test('handles price as int', () {
        final data = {'price': 99};
        final model = PackageModel.fromFirestore(data, 'id');
        expect(model.price, 99.0);
      });

      test('handles price as double', () {
        final data = {'price': 249.5};
        final model = PackageModel.fromFirestore(data, 'id');
        expect(model.price, 249.5);
      });
    });

    group('toFirestore', () {
      test('serializes all fields correctly', () {
        const model = PackageModel(
          id: 'basic',
          nameKey: 'Basic',
          descriptionKey: 'For casual fans',
          price: 99.0,
          benefits: [
            PackageBenefit(iconKey: '🎵', labelKey: 'benefit_one_artist'),
          ],
          isBestValue: false,
          isPopular: true,
          accentHex: '#29B6F6',
          durationMonths: 1,
        );

        final map = model.toFirestore();

        expect(map['nameKey'], 'Basic');
        expect(map['descriptionKey'], 'For casual fans');
        expect(map['price'], 99.0);
        expect(map['isBestValue'], false);
        expect(map['isPopular'], true);
        expect(map['accentHex'], '#29B6F6');
        expect(map['durationMonths'], 1);
        expect(map['benefits'], [
          {'iconKey': '🎵', 'labelKey': 'benefit_one_artist'}
        ]);
        // id should not be in Firestore data (it's the doc ID)
        expect(map.containsKey('id'), false);
      });
    });

    group('toFirestore <-> fromFirestore roundtrip', () {
      test('data survives serialization roundtrip', () {
        const original = PackageModel(
          id: 'standard',
          nameKey: 'Standard',
          descriptionKey: 'For dedicated listeners',
          price: 249.0,
          benefits: [
            PackageBenefit(iconKey: '🎵', labelKey: 'benefit_all_artists'),
            PackageBenefit(iconKey: '🔊', labelKey: 'benefit_hd'),
          ],
          isBestValue: false,
          isPopular: true,
          accentHex: '#9C4FDC',
          durationMonths: 1,
        );

        final map = original.toFirestore();
        final restored = PackageModel.fromFirestore(map, 'standard');

        expect(restored.id, original.id);
        expect(restored.nameKey, original.nameKey);
        expect(restored.price, original.price);
        expect(restored.benefits.length, original.benefits.length);
        expect(restored.isPopular, original.isPopular);
        expect(restored.isBestValue, original.isBestValue);
      });
    });

    group('mockPackages', () {
      test('returns 3 packages', () {
        final packages = PackageModel.mockPackages();
        expect(packages.length, 3);
      });

      test('contains basic, standard, premium', () {
        final packages = PackageModel.mockPackages();
        expect(packages.map((p) => p.id), ['basic', 'standard', 'premium']);
      });

      test('prices are in ascending order', () {
        final packages = PackageModel.mockPackages();
        expect(packages[0].price, lessThan(packages[1].price));
        expect(packages[1].price, lessThan(packages[2].price));
      });

      test('standard is popular, premium is best value', () {
        final packages = PackageModel.mockPackages();
        final standard = packages.firstWhere((p) => p.id == 'standard');
        final premium = packages.firstWhere((p) => p.id == 'premium');
        expect(standard.isPopular, true);
        expect(premium.isBestValue, true);
      });
    });
  });
}
