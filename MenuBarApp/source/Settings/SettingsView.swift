import SwiftUI

struct SettingsView: View {
    private enum Tabs: Hashable {
        case general
    }

    @State private var selectedTab: Tabs = .general

    var body: some View {
        TabView(selection: $selectedTab) {
            GeneralSettingsView()
                .tabItem {
                    Label("General", systemImage: "gear")
                }
                .tag(Tabs.general)
        }
        .tint(.accentColor)
        .padding(20)
        .frame(width: 450, alignment: .leading)
    }
}

struct GeneralSettingsView: View {
    @AppStorage("exampleToggle") private var exampleToggle: Bool = false
    @AppStorage("exampleChoice") private var exampleChoice: String = "Option A"

    private let choices = ["Option A", "Option B", "Option C"]

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Section {
                Toggle("Enable notifications", isOn: $exampleToggle)
            }
            .modifier(PreferencesTabViewModifier(sectionTitle: "Preferences"))

            Section {
                Picker("Default option:", selection: $exampleChoice) {
                    ForEach(choices, id: \.self) { choice in
                        Text(choice).tag(choice)
                    }
                }
                .pickerStyle(.segmented)
            }
            .modifier(PreferencesTabViewModifier(sectionTitle: "Options"))

            Section {
                VStack(alignment: .leading, spacing: 8) {
                    Text("This is a demo macOS menu bar app.")
                        .font(.callout)
                        .foregroundStyle(.secondary)

                    Text("Version \(NSApplication.appVersion) (\(NSApplication.buildNumber))")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }
            }
            .modifier(PreferencesTabViewModifier(sectionTitle: "About"))
        }
    }
}

#Preview {
    SettingsView()
}
