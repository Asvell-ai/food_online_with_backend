import 'package:equatable/equatable.dart';
import 'package:food_online_with_backend/src/core/config/app_config.dart';

class Coupon extends Equatable {
  final String code;
  final String description;
  final double amount;
  final bool isActive;
  final String? picture;

  const Coupon({
    required this.code,
    required this.description,
    required this.amount,
    required this.isActive,
    this.picture,
  });

  factory Coupon.fromStrapi(Map<String, dynamic> json) {
    final Map<String, dynamic> data = json.containsKey('attributes')
        ? json['attributes'] as Map<String, dynamic>
        : json;

    final pictureItem = data['picture'];
    String? picture;
    if (pictureItem != null && pictureItem is Map) {
      final pictureData = pictureItem['data'];
      if (pictureData != null) {
        final attrsImage =
            pictureData['attributes'] as Map<String, dynamic>? ?? {};
        final url = attrsImage['url'] as String?;
        if (url != null) {
          picture = url.startsWith('http') ? url : '${AppConfig.baseUrl}$url';
        }
      }
    }

    return Coupon(
      code: data['code'] as String? ?? 'No Code',
      description: data['description'] as String? ?? 'No Description',
      amount: _toDouble(data['amount']),
      isActive: data['isActive'] as bool? ?? false,
      picture: picture,
    );
  }

  @override
  List<Object?> get props => [code, description, amount, isActive, picture];

  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }
}
