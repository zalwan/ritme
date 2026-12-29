import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../l10n/app_localizations.dart';

class WelcomeGate extends StatefulWidget {
  const WelcomeGate({super.key, required this.prefs, required this.child});

  final SharedPreferences prefs;
  final Widget child;

  @override
  State<WelcomeGate> createState() => _WelcomeGateState();
}

class _WelcomeGateState extends State<WelcomeGate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      showWelcomeDialogIfNeeded(context, widget.prefs);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

Future<void> showWelcomeDialogIfNeeded(
  BuildContext context,
  SharedPreferences prefs,
) async {
  if (prefs.getBool(AppConstants.welcomeSeenKey) ?? false) return;
  if (!context.mounted) return;

  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => AlertDialog(
      icon: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          'assets/icon/app_icon.png',
          width: 56,
          height: 56,
          fit: BoxFit.cover,
        ),
      ),
      title: Text(AppLocalizations.of(dialogContext).welcomeTitle),
      content: Text(AppLocalizations.of(dialogContext).welcomeBody),
      actions: [
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(AppLocalizations.of(dialogContext).welcomeStart),
        ),
      ],
    ),
  );

  await prefs.setBool(AppConstants.welcomeSeenKey, true);
}
