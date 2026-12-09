import AppTrackingTransparency
import AdSupport
import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var attObserver: NSObjectProtocol?
  private var attChannel: FlutterMethodChannel?

  deinit {
    if let observer = attObserver {
      NotificationCenter.default.removeObserver(observer)
    }
  }

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    UNUserNotificationCenter.current().delegate = self
    application.registerForRemoteNotifications()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let channel = FlutterMethodChannel(
      name: "com.codex.story.official/att",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { [weak self] call, result in
      if call.method == "requestTrackingAuthorization" {
        guard let self = self else {
          result(0)
          return
        }
        self.requestTrackingWhenActive(result: result)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
    self.attChannel = channel
  }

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
