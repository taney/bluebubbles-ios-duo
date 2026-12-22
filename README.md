# BlueBubbles iOS Duo

BlueBubbles iOS Duo is Taney's iPhone fork of [BlueBubbles](https://github.com/BlueBubblesApp/bluebubbles-app), based on upstream `master` / `v2.1.6+96`. It brings the BlueBubbles client to iPhone, with full-bleed layout support for iPhone Duo and a strict Stealth mode that never marks chats read on the Mac unless you ask it to.

BlueBubbles still needs a Mac running the BlueBubbles Server and an Apple ID signed into Messages.

This project is not affiliated with Apple. iMessage is a trademark of Apple Inc.

---

## Stealth Mode (Never Mark Read)

Stealth Mode is the core feature of this fork. On iOS it is **on by default**.

When **Stealth / Never Mark Read** is enabled:

- Opening a chat does not mark it read on the Mac
- Incoming messages in an open chat do not mark the thread read on the Mac
- Returning to the app does not mark the active chat read
- Per-chat automatic read receipts are ignored
- **Mark All as Read** only clears local unread state
- Notification mark-read actions do not mark the chat read on the Mac

The Mac is updated only when you explicitly tap **Mark Read on Mac** in the chat header or use the chat-list swipe action. That action asks for confirmation, then marks the chat read on the Mac and sends a read receipt.

A **Stealth** badge appears in the chat list and conversation header while the mode is active.

Optional companion setting: **Keep Local Unread Badge**. When this is on, peeking at a thread leaves the local unread dot in place.

Find both toggles in **Settings → Private API**.

---

## iPhone Duo

This fork is tuned for iPhone Duo and current iOS:

- iOS 16+ deployment target, Xcode 27.1 / `iphoneos27.1`
- Edge-to-edge full-bleed layout with a launch storyboard, landscape support, and no letterboxing
- Two-pane split view (chat list + conversation) on the wide inner display
- Hardware keyboard shortcuts, including Enter to send and Cmd+K to search
- iOS-skin camera button
- Foreground local notifications (native iMessage already covers background alerts)
- Visible app version and build number in Settings

Bundle ID: `com.heartpressed.bluebubbles`  
Display name: `BlueBubbles`

---

## Install from GitHub Releases

Each push and manual workflow run publishes an unsigned IPA:

1. Open this repository's **Releases** page
2. Download `BlueBubbles-iOS-Duo-v2.1.6-b<RUN_NUMBER>-unsigned.ipa`
3. Sideload it with AltStore, Sideloadly, or another IPA installer
4. Trust the developer certificate on the iPhone if iOS asks
5. Connect the app to your BlueBubbles Server

Release tags look like `v2.1.6-ios-b<RUN_NUMBER>`.

The GitHub Actions workflow builds with Flutter 3.50.0 on the `xcode-27` runner (`iphoneos27.1`) and attaches the IPA to the release.

---

## Server setup

1. Install **BlueBubbles Server** on a Mac: [Server releases](https://github.com/BlueBubblesApp/BlueBubbles-Server/releases)
2. Sign into Messages with the Apple ID you want to use
3. Enable the Private API helper if you want typing indicators, tapbacks, and **Mark Read on Mac**
4. Enter the server URL and password in the iOS app

Private API setup: [helper bundle installation](https://docs.bluebubbles.app/helper-bundle/installation)

---

## Changelog

### 2.1.6 iOS Duo

- Forked upstream BlueBubbles `v2.1.6+96` for iPhone
- Raised the iOS deployment target to 16.0 (required by google_mlkit_commons) and set bundle ID `com.heartpressed.bluebubbles`
- Added Stealth / Never Mark Read, defaulting to on for iOS
- Added **Mark Read on Mac** in the conversation header and chat-list swipe actions
- Added the optional Keep Local Unread Badge setting
- Guarded Android-only notification and FCM method channels on iOS
- Enabled iOS local notifications for in-app / foreground alerts
- Enabled split view on the iPhone Duo inner display
- Enabled hardware keyboard shortcuts on iOS
- Show camera capture on the iOS skin
- Show app version and build number in Settings
- Added an unsigned IPA GitHub Release workflow
- Adopted the iOS 27 `UIScene` lifecycle (`UIApplicationSceneManifest` + `FlutterImplicitEngineDelegate`) for Xcode 27.1 / iPhone Duo launch stability
- Hardened iOS startup: guarded Android-only display-mode, receive-intent, dynamic-color, and MLKit plugins, deferred iOS notification permission prompts until post-frame, and wrapped `initStartupServices` so any startup error renders a scrollable error screen with version/build info

---

## Upstream

Application logic, theming, and server protocol support come from the Apache-2.0 licensed [BlueBubbles app](https://github.com/BlueBubblesApp/bluebubbles-app). See [LICENSE](LICENSE).

Upstream docs and community:

- [bluebubbles.app](https://bluebubbles.app)
- [docs.bluebubbles.app](https://docs.bluebubbles.app)
- [Discord](https://discord.gg/6nrGRHT)

---

## License

BlueBubbles is released under the terms of the [LICENSE](LICENSE) file in this repository.
