import AppTrackingTransparency
import AdSupport
import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate {
  private var attObserver: NSObjectProtocol?

  deinit {
    if let observer = attObserver {
      NotificationCenter.default.removeObserver(observer)
    }
  }

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self
    }
    application.registerForRemoteNotifications()
    GeneratedPluginRegistrant.register(with: self)
    let launchResult = super.application(application, didFinishLaunchingWithOptions: launchOptions)

    if let controller = window?.rootViewController as? FlutterViewController {
      let attChannel = FlutterMethodChannel(
        name: "com.codex.story.official/att",
        binaryMessenger: controller.binaryMessenger
      )
      attChannel.setMethodCallHandler { [weak self] call, result in
        if call.method == "requestTrackingAuthorization" {
          if #available(iOS 14, *) {
            guard let self = self else {
              result(0)
              return
            }
            self.requestTrackingWhenActive(result: result)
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

  @available(iOS 14, *)
  private func requestTrackingWhenActive(result: @escaping FlutterResult) {
    let status = ATTrackingManager.trackingAuthorizationStatus
    guard status == .notDetermined else {
      DispatchQueue.main.async {
        result(Int(status.rawValue))
      }
      return
    }

    let requestAuthorization = {
      ATTrackingManager.requestTrackingAuthorization { newStatus in
        DispatchQueue.main.async {
          result(Int(newStatus.rawValue))
        }
      }
    }

    if UIApplication.shared.applicationState == .active {
      requestAuthorization()
      return
    }

    if let existingObserver = attObserver {
      NotificationCenter.default.removeObserver(existingObserver)
      attObserver = nil
    }

    attObserver = NotificationCenter.default.addObserver(
      forName: UIApplication.didBecomeActiveNotification,
      object: nil,
      queue: .main
    ) { [weak self] _ in
      if let observer = self?.attObserver {
        NotificationCenter.default.removeObserver(observer)
        self?.attObserver = nil
      }
      requestAuthorization()
    }
  }
}
