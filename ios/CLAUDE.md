# ios/ — iOS Native (iPhone Duo)

Custom Swift: `Runner/AppDelegate.swift` — standard Flutter app delegate. Registers plugins only via `GeneratedPluginRegistrant`.

Deployment target is iOS 15.0. Bundle ID is `com.heartpressed.bluebubbles`. Display name is `BlueBubbles`.

`Info.plist` includes the privacy usage descriptions, `LaunchScreen`, `UIApplicationSupportsIndirectInputEvents`, and portrait + landscape orientations so the app can render edge-to-edge on iPhone Duo.

`Podfile` pins `platform :ios, '15.0'` and forces `IPHONEOS_DEPLOYMENT_TARGET = '15.0'` on every pod.

Android-only method channels (`com.bluebubbles.messaging`) are no-ops on iOS. Foreground notifications use `flutter_local_notifications` with `DarwinInitializationSettings`. Background push is unused because native iMessage already notifies.

## Adding a Method Channel on iOS
1. Add the channel handler in `AppDelegate.swift` inside `application(_:didFinishLaunchingWithOptions:)`
2. Register the channel name matching `lib/services/backend/java_dart_interop/method_channel_service.dart`
