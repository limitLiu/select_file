import Cocoa
import FlutterMacOS
import UniformTypeIdentifiers

public class SelectFilePlugin: NSObject, FlutterPlugin {
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: "select_file", binaryMessenger: registrar.messenger)
        let instance = SelectFilePlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }
    
    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let method = Method(rawValue: call.method)
        switch method {
        case .select:
            let openPanel = NSOpenPanel()
            openPanel.canChooseFiles = true
            openPanel.canChooseDirectories = false
            openPanel.allowsMultipleSelection = false
            openPanel.allowedContentTypes = []
            openPanel.begin { r in
                switch r {
                case NSApplication.ModalResponse.OK:
                    if let url = openPanel.url {
                        result(url.absoluteString)
                    }
                default:
                    break
                }
            }
        default:
            result(FlutterMethodNotImplemented)
        }
    }
}
