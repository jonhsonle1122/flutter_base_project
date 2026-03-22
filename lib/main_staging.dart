import 'package:flutter_base/bootstrap.dart'; 
import 'package:flutter_base/core/config/app_config.dart'; 
 
Future<void> main() async { 
  await bootstrap(config: AppConfig.staging()); 
}
