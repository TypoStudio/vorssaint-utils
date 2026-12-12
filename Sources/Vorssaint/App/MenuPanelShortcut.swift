// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import AppKit
import Carbon.HIToolbox

/// A global key for the menu bar panel, the one surface that otherwise opens
/// only from a click on its icon. Off until it is turned on, so an update
/// takes no key from anyone.
final class MenuPanelShortcut: ObservableObject {
    static let shared = MenuPanelShortcut()

    /// A free spot on the control-option-command layer the other tools share.
    static let defaultShortcut = GlobalShortcut(keyCode: Int64(kVK_ANSI_A),
                                                modifiers: [.control, .option, .command])

    @Published private(set) var registrationFailed = false

    /// Opens or closes the panel; set once by the app delegate, which owns it.
    var onPress: (() -> Void)? {
        didSet { hotkey.onPress = onPress }
    }

    private let hotkey = QuickToolHotkey(id: 82)

    private init() {}

    var isEnabled: Bool {
        UserDefaults.standard.bool(forKey: DefaultsKey.menuPanelShortcutEnabled)
    }

    var savedShortcut: GlobalShortcut {
        GlobalShortcut.saved(for: DefaultsKey.menuPanelShortcut, fallback: Self.defaultShortcut)
    }

    func syncWithPreferences() {
        // While a shortcut field listens, every key stays released for it.
        let wanted = isEnabled && !ShortcutCapture.isCapturing
        registrationFailed = !hotkey.sync(enabled: wanted, shortcut: savedShortcut,
                                          storageKey: DefaultsKey.menuPanelShortcut)
    }
}
