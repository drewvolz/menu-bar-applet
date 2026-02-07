import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            header
            content
        }
        .padding(.vertical)
        .background(VisualEffectBlur())
        .frame(width: 300, height: 300)
    }

    private var header: some View {
        VStack {
            HStack {
                Text("Menu Bar App")
                    .font(.headline)

                Spacer()

                Button(action: { NSApplication.openSettings() }) {
                    Image(systemName: "gear")
                }
                .foregroundColor(.primary)
                .buttonStyle(.bordered)
            }
            .padding(.horizontal)

            Divider()
                .padding(.horizontal)
                .foregroundColor(.secondary)
        }
    }

    private var content: some View {
        VStack {
            Spacer()

            Text("Hello, World!")
                .font(.title)
                .foregroundStyle(.primary)

            Spacer()
        }
    }
}

/// Applies a translucent vibrancy effect behind the popover content.
struct VisualEffectBlur: NSViewRepresentable {
    @Environment(\.colorScheme) var colorScheme: ColorScheme

    func makeNSView(context: Context) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.material = colorScheme == .dark ? .hudWindow : .menu
        view.blendingMode = .behindWindow
        view.state = .active
        return view
    }

    func updateNSView(_ nsView: NSVisualEffectView, context: Context) {}
}

#Preview {
    ContentView()
        .colorScheme(.dark)
}

#Preview {
    ContentView()
        .colorScheme(.light)
}
