import 'package:flutter_riverpod/flutter_riverpod.dart'; 
 
enum AppEnvironment { 
  dev, 
  staging, 
  prod, 
} 
 
class AppConfig { 
  const AppConfig({ 
    required this.environment, 
    required this.appName, 
    required this.apiBaseUrl, 
    required this.enableNetworkLog, 
  }); 
 
  factory AppConfig.dev() { 
    return AppConfig( 
      environment: AppEnvironment.dev, 
      appName: const String.fromEnvironment('APP_NAME', defaultValue: 'Flutter Product Base Dev'), 
      apiBaseUrl: const String.fromEnvironment('API_BASE_URL', defaultValue: 'https://api.dev.example.com'), 
      enableNetworkLog: true, 
    ); 
  } 
 
  factory AppConfig.staging() { 
    return AppConfig( 
      environment: AppEnvironment.staging, 
      appName: const String.fromEnvironment('APP_NAME', defaultValue: 'Flutter Product Base Staging'), 
      apiBaseUrl: const String.fromEnvironment('API_BASE_URL', defaultValue: 'https://api.staging.example.com'), 
      enableNetworkLog: true, 
    ); 
  } 
 
  factory AppConfig.prod() { 
    return AppConfig( 
      environment: AppEnvironment.prod, 
      appName: const String.fromEnvironment('APP_NAME', defaultValue: 'Flutter Product Base'), 
      apiBaseUrl: const String.fromEnvironment('API_BASE_URL', defaultValue: 'https://api.example.com'), 
      enableNetworkLog: false, 
    ); 
  } 
 
  final AppEnvironment environment; 
  final String appName; 
  final String apiBaseUrl; 
  final bool enableNetworkLog; 
} 
 
final appConfigProvider = Provider<AppConfig>((ref) { 
  throw UnimplementedError('Override appConfigProvider in bootstrap().'); 
});
