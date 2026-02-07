import SwiftUI

enum PlistKey: String {
    case Build = "CFBundleVersion"
    case Name = "CFBundleName"
    case Identifier = "CFBundleIdentifier"
    case Version = "CFBundleShortVersionString"
}

extension NSApplication {
    // MARK: Build info

    static var appVersion: String {
        return Bundle.main.object(forInfoDictionaryKey: PlistKey.Version.rawValue) as? String ?? ""
    }

    static var buildNumber: String {
        return Bundle.main.object(forInfoDictionaryKey: PlistKey.Build.rawValue) as? String ?? ""
    }

    static var bundleName: String {
        return Bundle.main.object(forInfoDictionaryKey: PlistKey.Name.rawValue) as? String ?? ""
    }

    static var bundleIdentifier: String {
        return Bundle.main.object(forInfoDictionaryKey: PlistKey.Identifier.rawValue) as? String ?? ""
    }

    // MARK: Dock icon and settings

    private static func show(ignoringOtherApps: Bool = true) {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: ignoringOtherApps)
    }

    static func hide() {
        NSApp.setActivationPolicy(.accessory)
        NSApp.deactivate()
    }

    static func openSettings() {
        let environment = EnvironmentValues()
        environment.openSettings()
        show()
    }
}
