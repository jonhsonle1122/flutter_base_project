import 'package:flutter/material.dart'; 
import 'package:flutter_base/features/home/presentation/pages/home_page.dart'; 
import 'package:flutter_base/l10n/l10n.dart'; 
import 'package:go_router/go_router.dart'; 
 
class SplashPage extends StatefulWidget { 
  const SplashPage({super.key}); 
 
  static const routeName = 'splash'; 
  static const routePath = '/'; 
 
  @override 
  State<SplashPage> createState() => _SplashPageState(); 
} 
 
class _SplashPageState extends State<SplashPage> { 
  @override 
  void initState() { 
    super.initState(); 
    Future<void>.delayed(const Duration(milliseconds: 600), () { 
      if (!mounted) { 
        return; 
      } 
      context.go(HomePage.routePath); 
    }); 
  } 
 
  @override 
  Widget build(BuildContext context) { 
    final theme = Theme.of(context); 
 
    return Scaffold( 
      body: Center( 
        child: Column( 
          mainAxisSize: MainAxisSize.min, 
          children: [ 
            CircularProgressIndicator( 
              color: theme.colorScheme.primary, 
            ), 
            const SizedBox(height: 16), 
            Text( 
              context.l10n.splashPreparing, 
              style: theme.textTheme.titleMedium, 
            ), 
          ], 
        ), 
      ), 
    ); 
  } 
}
