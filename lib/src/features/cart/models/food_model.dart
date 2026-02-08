import 'package:food_online_with_backend/src/core/config/app_config.dart';

class Food {
  final int id;
  final String name;
  final double price;
  final String? picture;

  const Food({
    required this.id,
    required this.name,
    required this.price,
    this.picture,
  });

  factory Food.fromStrapi(Map<String, dynamic> json) {
    final int id = json['id'] as int;

    final Map<String, dynamic> data = json.containsKey('attributes')
        ? json['attributes'] as Map<String, dynamic>
        : json;
    print('DEBUG: Food ID $id available keys: ${data.keys.join(', ')}');

    final pictureItem = data['picture'];
    String? imageUrl;

    if (pictureItem != null) {
      if (pictureItem is Map) {
        final pictureData = pictureItem['data'];
        if (pictureData != null && pictureData is Map) {
          final attrs =
              pictureData['attributes'] as Map<String, dynamic>? ??
              pictureData as Map<String, dynamic>;
          final url = attrs['url'] as String?;
          if (url != null) {
            imageUrl = url.startsWith('http')
                ? url
                : '${AppConfig.baseUrl}$url';
          }
        } else if (pictureItem['url'] != null) {
       
          final url = pictureItem['url'] as String?;
          if (url != null) {
            imageUrl = url.startsWith('http')
                ? url
                : '${AppConfig.baseUrl}$url';
          }
        }
      } else if (pictureItem is String) {

        imageUrl = pictureItem.startsWith('http')
            ? pictureItem
            : '${AppConfig.baseUrl}$pictureItem';
      }
    }

    return Food(
      id: id,
      name: data['name'] as String? ?? 'No Name',
      price: _toDouble(data['price']),
      picture: imageUrl,
    );
  }

  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }
}
