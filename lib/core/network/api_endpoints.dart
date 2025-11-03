import '../../config/app_config.dart';

class ApiEndpoints {
  static const String baseUrl = AppConfig.baseUrl;
  static const String login = "/rpc/login/identity/check";
  static const String profile = "/user/profile";
}
