import SwiftUI

struct MenuCommands: Commands {
    @SwiftUI.Environment(\.openURL) var openURL: OpenURLAction
    let year = Calendar(identifier: .gregorian).component(.year, from: Date())

    var body: some Commands {
        // Override the default About menu item with a custom about panel
        CommandGroup(replacing: .appInfo) {
            Button("About \(NSApplication.bundleName)") {
                NSApplication.shared.orderFrontStandardAboutPanel(
                    options: [
                        NSApplication.AboutPanelOptionKey.credits: NSAttributedString(
                            string: "A macOS menu bar app demo",
                            attributes: [
                                NSAttributedString.Key.font: NSFont.systemFont(ofSize: NSFont.smallSystemFontSize, weight: .regular)
                            ]
                        ),
                        NSApplication.AboutPanelOptionKey(rawValue: "Copyright"): "© \(year)"
                    ]
                )
            }
        }

        // Override the default Help menu with custom links
        CommandGroup(replacing: .help) {
            Button("Documentation") {
                if let url = URL(string: "https://developer.apple.com/documentation/swiftui") {
                    openURL(url)
                }
            }

            Divider()

            Button("Report a Bug") {
                if let url = URL(string: "https://github.com") {
                    openURL(url)
                }
            }

            Button("Request a Feature") {
                if let url = URL(string: "https://github.com") {
                    openURL(url)
                }
            }
        }
    }
}
