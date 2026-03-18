import 'package:get/get.dart';
import 'package:code_frame/core/network/api_client.dart';
import 'package:code_frame/core/services/local_service.dart';
import 'package:code_frame/core/services/log_service.dart';
import 'package:code_frame/core/services/network_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Register singleton instances
    Get.put<LocalService>(LocalService.instance, permanent: true);
    Get.put<LogService>(LogService.instance, permanent: true);
    Get.put<NetworkService>(NetworkService(), permanent: true);
    Get.put<ApiClient>(ApiClient.instance, permanent: true);
  }
}
