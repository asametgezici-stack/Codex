import AppTrackingTransparency
import AdSupport
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    let launchResult = super.application(application, didFinishLaunchingWithOptions: launchOptions)

    if let controller = window?.rootViewController as? FlutterViewController {
      let attChannel = FlutterMethodChannel(
        name: "com.codex.story.official/att",
        binaryMessenger: controller.binaryMessenger
      )
      attChannel.setMethodCallHandler { call, result in
        if call.method == "requestTrackingAuthorization" {
          if #available(iOS 14, *) {
            let status = ATTrackingManager.trackingAuthorizationStatus
            if status == .notDetermined {
              ATTrackingManager.requestTrackingAuthorization { newStatus in
                DispatchQueue.main.async {
                  result(Int(newStatus.rawValue))
                }
              }
            } else {
              result(Int(status.rawValue))
            }
          } else {
            result(3) // authorized on iOS < 14
          }
        } else {
          result(FlutterMethodNotImplemented)
        }
      }
    }

    return launchResult
  }
}
