import 'package:bluebubbles/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Compact status chip shown while Stealth / Never Mark Read is active.
class StealthStatusBadge extends StatelessWidget {
  const StealthStatusBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!SettingsSvc.settings.stealthNeverMarkRead.value) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Tooltip(
          message: "Stealth Mode: chats are never marked read on your Mac unless you tap Mark Read on Mac",
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: context.theme.colorScheme.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              "Stealth",
              style: context.theme.textTheme.labelSmall!.copyWith(
                color: context.theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      );
    });
  }
}
