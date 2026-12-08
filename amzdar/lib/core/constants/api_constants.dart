class ApiConstants {
  // On Android emulator, 10.0.2.2 maps to your PC's localhost.
  // On a real device, replace with your PC's local IP (e.g. http://192.168.1.X:8090/api)
  static const String baseUrl = 'http://10.0.2.2:8090/api';
  static const String loginEndpoint = '$baseUrl/auth/login';
  static const String signupEndpoint = '$baseUrl/auth/signup';
  static const String entreprisesEndpoint = '$baseUrl/auth/entreprises';
}
