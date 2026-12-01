import AppKit
import SwiftUI

/// The Settings window: a toolbar of tabs, one for each pane.
@MainActor
final class SettingsWindow {
    private let window: NSWindow

    init(model: HistoryModel) {
        let tabs = NSTabViewController()
        tabs.tabStyle = .toolbar
        for pane in SettingsPane.allCases {
            tabs.addTabViewItem(Self.tab(for: pane, model: model))
        }
        window = NSWindow(contentViewController: tabs)
        window.styleMask = [.titled, .closable]
        window.isReleasedWhenClosed = false
    }

    func show() {
        if !window.isVisible { window.center() }
        NSApp.activate()
        window.makeKeyAndOrderFront(nil)
    }

    private static func tab(for pane: SettingsPane, model: HistoryModel) -> NSTabViewItem {
        let view = Group {
            switch pane {
            case .general: GeneralSettings(model: model)
            case .privacy: PrivacySettings()
            case .shortcuts: ShortcutsSettings()
            }
        }
        let controller = NSHostingController(rootView: view)
        controller.sizingOptions = .preferredContentSize
        controller.title = pane.title
        let item = NSTabViewItem(viewController: controller)
        item.image = NSImage(systemSymbolName: pane.systemImage, accessibilityDescription: pane.title)
        return item
    }
}
