import 'package:dio/dio.dart';
import 'package:food_online_with_backend/src/features/cart/models/coupon_models.dart';
import 'package:food_online_with_backend/src/features/cart/models/food_model.dart';
import 'package:food_online_with_backend/src/core/config/app_config.dart';

class StoreApiService {
  final Dio _dio;

  StoreApiService({String? baseUrl})
    : _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl ?? AppConfig.baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );

  Future<List<Food>> fetchFoods() async {
    try {
      final Response response = await _dio.get(
        '/api/foods',
        queryParameters: {'populate': 'picture', 'pagination[pageSize]': 100},
      );

      final data = response.data;
      if (data == null || data['data'] == null) return [];

      print(
        'DEBUG: Raw food data (first item): ${data['data'].isNotEmpty ? data['data'].first : 'EMPTY'}',
      );

      final List list = data['data'] as List;
      return list.map((item) => Food.fromStrapi(item)).toList();
    } on DioException catch (e) {
      print('DEBUG: DioException in fetchFoods: ${e.response?.data}');
      throw Exception('Failed to load foods: ${e.message}');
    }
  }

  Future<List<Coupon>> fetchActiveCoupons() async {
    try {
      final Response response = await _dio.get(
        '/api/coupons',
        queryParameters: {
          'filters[isActive][\$eq]': true,
          'pagination[pageSize]': 100,
        },
      );

      final data = response.data;
      if (data == null || data['data'] == null) return [];

      print(
        'DEBUG: Raw coupon data (first item): ${data['data'].isNotEmpty ? data['data'].first : 'EMPTY'}',
      );

      final List list = data['data'] as List;
      return list.map((item) => Coupon.fromStrapi(item)).toList();
    } on DioException catch (e) {
      print('DEBUG: DioException in fetchActiveCoupons: ${e.response?.data}');
      throw Exception('Failed to load coupons: ${e.message}');
    }
  }


  Future<Coupon?> fetchCouponByCode(String code) async {
    try {
      final Response response = await _dio.get(
        '/api/coupons',
        queryParameters: {
          'filters[code][\$eq]': code,
          'filters[isActive][\$eq]': true,
          'pagination[pageSize]': 1,
        },
      );

      final data = response.data;
      if (data == null || data['data'] == null) return null;

      final List list = data['data'] as List;
      if (list.isEmpty) return null;

      return Coupon.fromStrapi(list.first);
    } on DioException catch (e) {
      print('DEBUG: DioException in fetchCouponByCode: ${e.response?.data}');
      throw Exception('Failed to apply coupon: ${e.message}');
    }
  }
}
