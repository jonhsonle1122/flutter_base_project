import 'package:flutter_base/features/home/data/repositories/home_repository_impl.dart'; 
import 'package:flutter_base/features/home/domain/entities/product_module.dart'; 
import 'package:flutter_base/features/home/domain/repositories/home_repository.dart'; 
import 'package:flutter_base/l10n/generated/app_localizations.dart'; 
import 'package:flutter_riverpod/flutter_riverpod.dart'; 
 
final homeRepositoryProvider = Provider<HomeRepository>((ref) { 
  return HomeRepositoryImpl(); 
}); 
 
final homeModulesProvider = FutureProvider.family<List<ProductModule>, AppLocalizations>((ref, l10n) async { 
  final repository = ref.watch(homeRepositoryProvider); 
  final result = await repository.getModules(l10n); 
 
  return result.when( 
    success: (data) => data, 
    failure: (message) => throw Exception(message), 
  ); 
});
