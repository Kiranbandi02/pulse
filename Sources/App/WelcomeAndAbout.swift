import SwiftUI
import AppKit

enum PulseLinks {
    static let github = URL(string: "https://github.com/Kiranbandi02/pulse")!
    static let releases = URL(string: "https://github.com/Kiranbandi02/pulse/releases/latest")!
}

struct WelcomeView: View {
    var onDone: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack(spacing: 14) {
                Image(nsImage: NSApp.applicationIconImage)
                    .resizable()
                    .frame(width: 64, height: 64)
                VStack(alignment: .leading, spacing: 4) {
                    Text("Welcome to Pulse").font(.title.weight(.bold))
                    Text("A friendlier Activity Monitor. Pulse explains what your Mac is doing, in plain English.")
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            VStack(alignment: .leading, spacing: 14) {
                welcomeRow("gauge.with.dots.needle.67percent", "See how your Mac is doing",
                           "Overview sums up processor, memory, disk and network, and names the app that is busiest.")
                welcomeRow("menubar.rectangle", "Keep a live readout in the menu bar",
                           "Network speed is the default. Settings can show processor, memory, or both instead.")
                welcomeRow("square.grid.2x2", "Add a desktop widget",
                           "Right-click the desktop, choose Edit Widgets, then add Pulse.")
                welcomeRow("hand.raised.fill", "Pulse only reads",
                           "It never quits, changes or controls another app. Nothing is sent off your Mac.")
            }

            HStack {
                Spacer()
                Button("Get started", action: onDone)
                    .keyboardShortcut(.defaultAction)
                    .buttonStyle(.borderedProminent)
            }
        }
        .padding(28)
        .frame(width: 520)
    }

    private func welcomeRow(_ symbol: String, _ title: String, _ detail: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: symbol)
                .font(.title3)
                .foregroundStyle(Palette.down)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.headline)
                Text(detail).font(.callout).foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

struct AboutView: View {
    private var version: String {
        let short = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.1"
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "2"
        return "Version \(short) (\(build))"
    }

    var body: some View {
        VStack(spacing: 14) {
            Image(nsImage: NSApp.applicationIconImage)
                .resizable()
                .frame(width: 72, height: 72)
            Text("Pulse").font(.title.weight(.bold))
            Text(version).font(.callout).foregroundStyle(.secondary)
            Text("A friendlier Activity Monitor for macOS. Live processor, memory, disk and network, explained in plain English.")
                .font(.callout)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            Text("Pulse only reads system statistics. It never quits or changes another process, and it makes no network requests.")
                .font(.caption)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            HStack(spacing: 16) {
                Link("GitHub", destination: PulseLinks.github)
                Link("Latest release", destination: PulseLinks.releases)
            }
            .font(.callout)
            Text("MIT License · Copyright © 2026 Kiran Bandi")
                .font(.caption2)
                .foregroundStyle(.tertiary)
        }
        .padding(28)
        .frame(width: 380)
    }
}

struct AboutCommand: View {
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        Button("About Pulse") {
            NSApp.activate(ignoringOtherApps: true)
            openWindow(id: "about")
        }
    }
}
