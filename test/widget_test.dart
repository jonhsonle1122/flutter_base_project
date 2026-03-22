import 'package:flutter/material.dart'; 
import 'package:flutter_base/app/app.dart'; 
import 'package:flutter_base/core/config/app_config.dart'; 
import 'package:flutter_riverpod/flutter_riverpod.dart'; 
import 'package:flutter_test/flutter_test.dart'; 
 
void main() { 
  testWidgets('renders localized splash state', (tester) async { 
    await tester.pumpWidget( 
      ProviderScope( 
        overrides: [ 
          appConfigProvider.overrideWithValue(AppConfig.dev()), 
        ], 
        child: App( 
          config: AppConfig.dev(), 
        ), 
      ), 
    ); 
 
    expect(find.text('Preparing your app...'), findsOneWidget); 
    expect(find.byType(CircularProgressIndicator), findsOneWidget); 
  }); 
}
