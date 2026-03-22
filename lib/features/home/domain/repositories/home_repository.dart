import 'package:flutter_base/core/result/result.dart'; 
import 'package:flutter_base/features/home/domain/entities/product_module.dart'; 
import 'package:flutter_base/l10n/generated/app_localizations.dart'; 
 
abstract interface class HomeRepository { 
  Future<Result<List<ProductModule>>> getModules(AppLocalizations l10n); 
}
