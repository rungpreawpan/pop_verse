class PackageBenefit {
  final String iconKey;
  final String labelKey;

  const PackageBenefit({required this.iconKey, required this.labelKey});
}

class PackageModel {
  final String id;
  final String nameKey;
  final String descriptionKey;
  final double price;
  final List<PackageBenefit> benefits;
  final bool isBestValue;
  final bool isPopular;
  final String accentHex;
  final int durationMonths;

  const PackageModel({
    required this.id,
    required this.nameKey,
    required this.descriptionKey,
    required this.price,
    required this.benefits,
    this.isBestValue = false,
    this.isPopular = false,
    required this.accentHex,
    this.durationMonths = 1,
  });

  factory PackageModel.fromFirestore(Map<String, dynamic> data, String docId) {
    final benefitsList = (data['benefits'] as List<dynamic>?)
            ?.map((b) => PackageBenefit(
                  iconKey: b['iconKey'] as String? ?? '',
                  labelKey: b['labelKey'] as String? ?? '',
                ))
            .toList() ??
        [];

    return PackageModel(
      id: docId,
      nameKey: data['nameKey'] as String? ?? '',
      descriptionKey: data['descriptionKey'] as String? ?? '',
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      benefits: benefitsList,
      isBestValue: data['isBestValue'] as bool? ?? false,
      isPopular: data['isPopular'] as bool? ?? false,
      accentHex: data['accentHex'] as String? ?? '#FFFFFF',
      durationMonths: data['durationMonths'] as int? ?? 1,
    );
  }

  Map<String, dynamic> toFirestore() => {
        'nameKey': nameKey,
        'descriptionKey': descriptionKey,
        'price': price,
        'benefits': benefits
            .map((b) => {'iconKey': b.iconKey, 'labelKey': b.labelKey})
            .toList(),
        'isBestValue': isBestValue,
        'isPopular': isPopular,
        'accentHex': accentHex,
        'durationMonths': durationMonths,
      };

  static List<PackageModel> mockPackages() => [
        const PackageModel(
          id: 'basic',
          nameKey: 'Basic',
          descriptionKey: 'Perfect for casual T-POP fans',
          price: 99,
          accentHex: '#29B6F6',
          benefits: [
            PackageBenefit(iconKey: '🎵', labelKey: 'benefit_one_artist'),
            PackageBenefit(iconKey: '🔊', labelKey: 'benefit_sd'),
            PackageBenefit(iconKey: '📱', labelKey: 'benefit_no_ads'),
          ],
        ),
        PackageModel(
          id: 'standard',
          nameKey: 'Standard',
          descriptionKey: 'For the dedicated T-POP listener',
          price: 249,
          accentHex: '#9C4FDC',
          isPopular: true,
          benefits: const [
            PackageBenefit(iconKey: '🎵', labelKey: 'benefit_all_artists'),
            PackageBenefit(iconKey: '🔊', labelKey: 'benefit_hd'),
            PackageBenefit(iconKey: '📱', labelKey: 'benefit_no_ads'),
            PackageBenefit(iconKey: '⬇️', labelKey: 'benefit_downloads'),
          ],
        ),
        PackageModel(
          id: 'premium',
          nameKey: 'Premium',
          descriptionKey: 'The ultimate T-POP experience',
          price: 499,
          accentHex: '#FFD700',
          isBestValue: true,
          benefits: const [
            PackageBenefit(iconKey: '🎵', labelKey: 'benefit_all_artists'),
            PackageBenefit(iconKey: '🎬', labelKey: 'benefit_4k'),
            PackageBenefit(iconKey: '⭐', labelKey: 'benefit_exclusive'),
            PackageBenefit(iconKey: '📱', labelKey: 'benefit_no_ads'),
            PackageBenefit(iconKey: '⬇️', labelKey: 'benefit_downloads'),
            PackageBenefit(iconKey: '🚀', labelKey: 'benefit_early_access'),
            PackageBenefit(iconKey: '🛍️', labelKey: 'benefit_merch_discount'),
          ],
        ),
      ];
}
