import Cocoa
import FlutterMacOS
import desktop_multi_window

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)
    RegisterCustomPlugins(controller: flutterViewController)
    
    DesktopMultiWindowPlugin.setWindowCreatedCallback { (controller) in
        RegisterCustomPlugins(controller: controller)
    }

    super.awakeFromNib()
  }
}

func RegisterCustomPlugins(controller: FlutterViewController) {
    let registrar = controller.registrar(forPlugin: "WindowUtils")
    let channel = FlutterMethodChannel(name: "com.sodevs.ffbeast/window_utils", binaryMessenger: registrar.messenger)
    
    channel.setMethodCallHandler { (call, result) in
        let window = controller.view.window
        
        guard let window = window else {
            result(FlutterError(code: "NO_WINDOW", message: "Window not found", details: nil))
            return
        }

        if call.method == "setAlwaysOnTop" {
            if let alwaysOnTop = call.arguments as? Bool {
                window.level = alwaysOnTop ? .floating : .normal
                result(nil)
            } else {
                 result(FlutterError(code: "INVALID_ARG", message: "Bool expected", details: nil))
            }
        } else if call.method == "setTitle" {
            if let title = call.arguments as? String {
                window.title = title
                result(nil)
            } else {
                result(FlutterError(code: "INVALID_ARG", message: "String expected", details: nil))
            }
        } else if call.method == "close" {
            window.close()
            result(nil)
        } else {
            result(FlutterMethodNotImplemented)
        }
    }
}
