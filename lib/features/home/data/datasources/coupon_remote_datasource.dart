import 'package:code_frame/core/network/api_client.dart';
import 'package:code_frame/core/errors/exceptions.dart';
import 'package:code_frame/features/home/data/models/coupon_model.dart';

abstract class CouponRemoteDataSource {
  Future<List<CouponModel>> getCoupons();
  Future<CouponModel> getCouponById(String id);
  Future<void> redeemCoupon(String id);
}

class CouponRemoteDataSourceImpl implements CouponRemoteDataSource {
  final ApiClient apiClient;

  CouponRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<List<CouponModel>> getCoupons() async {
    try {
      final response = await apiClient.get('/coupons');

      if (response.data == null) {
        throw ServerException(message: 'No data received');
      }

      final List<dynamic> data = response.data['data'] as List<dynamic>;
      return data
          .map((json) => CouponModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      if (e is ServerException || e is NetworkException) {
        rethrow;
      }
      throw ServerException(
        message: 'Failed to fetch coupons: ${e.toString()}',
      );
    }
  }

  @override
  Future<CouponModel> getCouponById(String id) async {
    try {
      final response = await apiClient.get('/coupons/$id');

      if (response.data == null) {
        throw ServerException(message: 'No data received');
      }

      return CouponModel.fromJson(
        response.data['data'] as Map<String, dynamic>,
      );
    } catch (e) {
      if (e is ServerException || e is NetworkException) {
        rethrow;
      }
      throw ServerException(message: 'Failed to fetch coupon: ${e.toString()}');
    }
  }

  @override
  Future<void> redeemCoupon(String id) async {
    try {
      await apiClient.post('/coupons/$id/redeem');
    } catch (e) {
      if (e is ServerException || e is NetworkException) {
        rethrow;
      }
      throw ServerException(
        message: 'Failed to redeem coupon: ${e.toString()}',
      );
    }
  }
}
