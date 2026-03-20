import 'package:code_frame/core/network/api_client.dart';
import 'package:code_frame/features/home/models/coupon_model.dart';

class CouponRepository {
  final ApiClient _apiClient;

  CouponRepository(this._apiClient);

  Future<List<Coupon>> getCoupons() async {
    try {
      final response = await _apiClient.get('/coupons');
      final List<dynamic> data = response.data['data'] as List<dynamic>;
      return data.map((json) => Coupon.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> redeemCoupon(String couponId) async {
    try {
      await _apiClient.post('/coupons/$couponId/redeem');
    } catch (e) {
      rethrow;
    }
  }
}
