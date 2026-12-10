import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Que los avisos se vean también con la app abierta.
    UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    // Recetas guardadas desde la hoja de compartir sin abrir la app
    // (ShareExtension/ShareViewController.swift, App Group compartido).
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PrezHomeShare") {
      let channel = FlutterMethodChannel(
        name: "prezhome/share", binaryMessenger: registrar.messenger())
      channel.setMethodCallHandler { call, result in
        guard call.method == "pending" else { return result(FlutterMethodNotImplemented) }
        let defaults = UserDefaults(suiteName: "group.com.prezhome.app")
        let list = defaults?.stringArray(forKey: "share.pending") ?? []
        defaults?.removeObject(forKey: "share.pending")
        result(list)
      }
    }
  }
}
