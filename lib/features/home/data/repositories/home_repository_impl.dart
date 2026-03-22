import 'package:flutter_base/core/result/result.dart'; 
import 'package:flutter_base/features/home/domain/entities/product_module.dart'; 
import 'package:flutter_base/features/home/domain/repositories/home_repository.dart'; 
import 'package:flutter_base/l10n/generated/app_localizations.dart'; 
 
class HomeRepositoryImpl implements HomeRepository { 
  @override 
  Future<Result<List<ProductModule>>> getModules(AppLocalizations l10n) async { 
    return Success([ 
      ProductModule( 
        title: l10n.moduleFeatureFirstTitle, 
        description: l10n.moduleFeatureFirstDescription, 
      ), 
      ProductModule( 
        title: l10n.moduleProductionDefaultsTitle, 
        description: l10n.moduleProductionDefaultsDescription, 
      ), 
      ProductModule( 
        title: l10n.moduleMaintainableTitle, 
        description: l10n.moduleMaintainableDescription, 
      ), 
    ]); 
  } 
}
