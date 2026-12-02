import 'package:material_ui/material_ui.dart';

class Product {
  final String code;
  final String? name;
  final String? brands;
  final String? quantity;
  final String? ingredientsText;
  final List<String> allergens;
  final String? nutriscoreGrade;
  final String? ecoscoreGrade;
  final int? novaGroup;
  final String? imageUrl;
  final double? energyKcal;
  final double? fat;
  final double? saturatedFat;
  final double? carbohydrates;
  final double? sugars;
  final double? proteins;
  final double? salt;

  Product({
    required this.code,
    this.name,
    this.brands,
    this.quantity,
    this.ingredientsText,
    this.allergens = const [],
    this.nutriscoreGrade,
    this.ecoscoreGrade,
    this.novaGroup,
    this.imageUrl,
    this.energyKcal,
    this.fat,
    this.saturatedFat,
    this.carbohydrates,
    this.sugars,
    this.proteins,
    this.salt,
  });

  Color nutriscoreColor() {
    return switch (nutriscoreGrade?.toLowerCase()) {
      'a' => const Color(0xFF038141),
      'b' => const Color(0xFF85BB2F),
      'c' => const Color(0xFFFECB02),
      'd' => const Color(0xFFEE8100),
      'e' => const Color(0xFFE63E11),
      _ => Colors.grey,
    };
  }

  String nutriscoreAssetGradeUrl() {
    return switch (nutriscoreGrade?.toLowerCase()) {
      'a' => 'https://static.openfoodfacts.org/images/attributes/dist/nutriscore-a-new-fr.svg',
      'b' => 'https://static.openfoodfacts.org/images/attributes/dist/nutriscore-b-new-fr.svg',
      'c' => 'https://static.openfoodfacts.org/images/attributes/dist/nutriscore-c-new-fr.svg',
      'd' => 'https://static.openfoodfacts.org/images/attributes/dist/nutriscore-d-new-fr.svg',
      'e' => 'https://static.openfoodfacts.org/images/attributes/dist/nutriscore-e-new-fr.svg',
      _ => 'https://fr.openfoodfacts.org/images/attributes/dist/nutriscore-unknown-new-en.svg',
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    final nutriments = json['nutriments'] as Map<String, dynamic>? ?? {};
    final images = json['selected_images'] as Map<String, dynamic>?;
    final frontDisplay =
        ((images?['front'] as Map<String, dynamic>?)?['display']
            as Map<String, dynamic>?);

    double? nutriment(String key) =>
        (nutriments['${key}_100g'] as num?)?.toDouble();

    return Product(
      code: json['code'] as String,
      name: json['product_name'] as String?,
      brands: json['brands'] as String?,
      quantity: json['quantity'] as String?,
      ingredientsText: json['ingredients_text'] as String?,
      allergens: (json['allergens_tags'] as List<dynamic>? ?? [])
          .map((tag) => (tag as String).split(':').last)
          .toList(),
      nutriscoreGrade: json['nutriscore_grade'] as String?,
      ecoscoreGrade: json['ecoscore_grade'] as String?,
      novaGroup: json['nova_group'] as int?,
      imageUrl: frontDisplay?['fr'] as String?,
      energyKcal: nutriment('energy-kcal'),
      fat: nutriment('fat'),
      saturatedFat: nutriment('saturated-fat'),
      carbohydrates: nutriment('carbohydrates'),
      sugars: nutriment('sugars'),
      proteins: nutriment('proteins'),
      salt: nutriment('salt'),
    );
  }
}
