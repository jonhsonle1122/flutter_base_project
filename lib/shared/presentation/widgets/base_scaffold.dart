import 'package:flutter/material.dart';
import 'package:flutter_base/core/constants/app_spacing.dart';

class BaseScaffold extends StatelessWidget {
  const BaseScaffold({
    required this.title,
    required this.body,
    this.actions = const [],
    super.key,
  });

  final String title;
  final Widget body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: actions,
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: body,
        ),
      ),
    );
  }
}

