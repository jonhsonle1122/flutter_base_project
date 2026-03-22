import 'package:flutter/material.dart'; 
import 'package:flutter_base/core/config/app_config.dart'; 
import 'package:flutter_base/core/constants/app_spacing.dart'; 
import 'package:flutter_base/features/home/presentation/providers/home_provider.dart'; 
import 'package:flutter_base/features/home/presentation/widgets/module_card.dart'; 
import 'package:flutter_base/l10n/app_locale.dart'; 
import 'package:flutter_base/l10n/l10n.dart'; 
import 'package:flutter_base/l10n/locale_provider.dart'; 
import 'package:flutter_base/shared/presentation/widgets/base_scaffold.dart'; 
import 'package:flutter_riverpod/flutter_riverpod.dart';
 
class HomePage extends ConsumerWidget { 
  const HomePage({super.key}); 
 
  static const routeName = 'home'; 
  static const routePath = '/home'; 
 
  @override 
  Widget build(BuildContext context, WidgetRef ref) { 
    final config = ref.watch(appConfigProvider); 
    final l10n = context.l10n; 
    final selectedLanguage = ref.watch(localeControllerProvider); 
    final modulesAsync = ref.watch(homeModulesProvider(l10n)); 
    final theme = Theme.of(context); 
 
    return BaseScaffold( 
      title: l10n.appTitle, 
      body: ListView( 
        children: [ 
          Text( 
            l10n.homeHeadline, 
            style: theme.textTheme.headlineMedium?.copyWith( 
              fontWeight: FontWeight.w800, 
            ), 
          ), 
          const SizedBox(height: AppSpacing.sm), 
          Text( 
            l10n.homeSubtitle, 
            style: theme.textTheme.bodyLarge, 
          ), 
          const SizedBox(height: AppSpacing.lg), 
          Wrap( 
            spacing: AppSpacing.sm, 
            runSpacing: AppSpacing.sm, 
            children: [ 
              _InfoChip(label: l10n.environmentChip(config.environment.name)), 
              _InfoChip(label: l10n.stackRiverpod), 
              _InfoChip(label: l10n.stackGoRouter), 
              _InfoChip(label: l10n.stackDio), 
            ], 
          ),
          const SizedBox(height: AppSpacing.lg), 
          Text( 
            l10n.languageSectionTitle, 
            style: theme.textTheme.titleLarge?.copyWith( 
              fontWeight: FontWeight.w700, 
            ), 
          ), 
          const SizedBox(height: AppSpacing.md), 
          SegmentedButton<AppLanguage>( 
            segments: [ 
              ButtonSegment<AppLanguage>( 
                value: AppLanguage.system, 
                label: Text(l10n.languageSystem), 
              ), 
              ButtonSegment<AppLanguage>( 
                value: AppLanguage.english, 
                label: Text(l10n.languageEnglish), 
              ), 
              ButtonSegment<AppLanguage>( 
                value: AppLanguage.vietnamese, 
                label: Text(l10n.languageVietnamese), 
              ), 
            ], 
            selected: {selectedLanguage}, 
            onSelectionChanged: (selection) { 
              ref.read(localeControllerProvider.notifier).setLanguage(selection.first); 
            }, 
          ), 
          const SizedBox(height: AppSpacing.lg), 
          Text( 
            l10n.foundationsTitle, 
            style: theme.textTheme.titleLarge?.copyWith( 
              fontWeight: FontWeight.w700, 
            ), 
          ), 
          const SizedBox(height: AppSpacing.md), 
          modulesAsync.when( 
            data: (modules) => Column( 
              children: [ 
                for (final module in modules) ...[ 
                  ModuleCard(module: module), 
                  const SizedBox(height: AppSpacing.md), 
                ], 
              ], 
            ),
            error: (error, _) => Text(l10n.homeLoadError(error.toString())), 
            loading: () => const Center( 
              child: Padding( 
                padding: EdgeInsets.all(AppSpacing.lg), 
                child: CircularProgressIndicator(), 
              ), 
            ), 
          ), 
          const SizedBox(height: AppSpacing.md), 
          Container( 
            padding: const EdgeInsets.all(AppSpacing.md), 
            decoration: BoxDecoration( 
              color: theme.colorScheme.surface, 
              borderRadius: BorderRadius.circular(20), 
            ), 
            child: Text( 
              l10n.homeFooterHint, 
              style: theme.textTheme.bodyMedium, 
            ), 
          ), 
        ], 
      ), 
    ); 
  } 
} 
 
class _InfoChip extends StatelessWidget { 
  const _InfoChip({ 
    required this.label, 
  }); 
 
  final String label; 
 
  @override 
  Widget build(BuildContext context) { 
    return Chip(label: Text(label)); 
  } 
}
