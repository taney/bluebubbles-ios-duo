import 'package:bluebubbles/database/models.dart';
import 'package:bluebubbles/helpers/ui/dialog_helpers.dart';
import 'package:bluebubbles/services/services.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

/// Strict "never mark read on the Mac" helpers for the iOS Duo fork.
class StealthMode {
  static bool get neverMarkRead {
    try {
      return SettingsSvc.settings.stealthNeverMarkRead.value;
    } catch (_) {
      return false;
    }
  }

  /// When stealth is on and this companion flag is set, peeking a thread leaves
  /// the local unread badge in place.
  static bool get keepLocalUnreadBadge {
    try {
      return neverMarkRead && SettingsSvc.settings.stealthKeepLocalUnreadBadge.value;
    } catch (_) {
      return false;
    }
  }

  /// Automatic opens, resumes, incoming messages, and "mark all as read" must
  /// not talk to the Mac while stealth is enabled.
  static bool get blockAutomaticServerMarkRead => neverMarkRead;

  /// Explicit user action: mark this chat read on the Mac and clear the local badge.
  static Future<void> markReadOnMac(BuildContext context, Chat chat) async {
    var confirmed = false;
    await showAreYouSure(
      context,
      title: "Mark Read on Mac?",
      content: const Text("This marks the chat read in Messages on your Mac and sends a read receipt."),
      yesText: "Mark Read",
      noText: "Cancel",
      onNo: () => Navigator.of(context, rootNavigator: true).pop(),
      onYes: () {
        confirmed = true;
        Navigator.of(context, rootNavigator: true).pop();
      },
    );
    if (!confirmed) return;

    await HttpSvc.chat.markRead(chat.guid, manual: true);
    await ChatsSvc.setChatHasUnread(chat, false, force: true, privateMark: false);
  }

  static Response blockedMarkReadResponse(String guid) {
    return Response(
      requestOptions: RequestOptions(path: '/chat/$guid/read'),
      statusCode: 200,
      data: {
        'status': 200,
        'message': 'Stealth mode blocked automatic mark-read',
        'data': null,
      },
    );
  }
}
