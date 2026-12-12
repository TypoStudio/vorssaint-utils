// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import SwiftUI

/// The switch and recorder for the menu bar panel's key. The panel is not a
/// hub feature, so it has no `GlobalShortcutRole`; the checks a role's row
/// makes against the other shortcuts are made here directly.
struct MenuPanelShortcutRow: View {
    @ObservedObject private var l10n = L10n.shared
    @ObservedObject private var owner = MenuPanelShortcut.shared
    @AppStorage(DefaultsKey.menuPanelShortcutEnabled) private var enabled = false
    @AppStorage(DefaultsKey.menuPanelShortcut)
    private var rawValue = MenuPanelShortcut.defaultShortcut.storageValue
    @State private var errorText: String?
    @State private var isRecording = false

    private var text: MenuPanelShortcutStrings { .localized(l10n.language) }

    private var shortcut: GlobalShortcut {
        GlobalShortcut(storageValue: rawValue) ?? MenuPanelShortcut.defaultShortcut
    }

    var body: some View {
        SettingsRow(symbol: "menubar.rectangle", title: text.title, caption: text.caption) {
            Toggle(text.title, isOn: $enabled)
                .labelsHidden()
                .toggleStyle(.switch)
                .onChange(of: enabled) { _, _ in
                    errorText = nil
                    owner.syncWithPreferences()
                }
        }
        VStack(alignment: .trailing, spacing: 5) {
            HStack(spacing: 8) {
                Spacer()
                ShortcutRecorderButton(shortcut: shortcut,
                                       isEnabled: enabled,
                                       waitingTitle: l10n.s.shortcutPressKeys,
                                       notCapturedAction: { errorText = l10n.s.shortcutNotCaptured },
                                       recordingChanged: { recording in
                                           isRecording = recording
                                           if recording { errorText = nil }
                                       },
                                       invalidAction: { errorText = l10n.s.shortcutInvalid },
                                       captureAction: save)
                    .frame(width: 108)
                    .disabled(!enabled)
                Button(l10n.s.shortcutReset) { save(MenuPanelShortcut.defaultShortcut) }
                    .disabled(!enabled || shortcut == MenuPanelShortcut.defaultShortcut)
            }
            if let errorText {
                Text(errorText)
                    .font(.caption)
                    .foregroundStyle(.orange)
            } else if isRecording {
                Text(ShortcutRecordingCaption.text(l10n.s, canClear: false))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            } else if enabled, owner.registrationFailed {
                Text(l10n.s.shortcutUnavailable)
                    .font(.caption)
                    .foregroundStyle(.orange)
            }
        }
        .padding(.leading, settingsRowTextInset)
        .onChange(of: l10n.language) { _, _ in errorText = nil }
    }

    private func save(_ next: GlobalShortcut) {
        // Another of the app's keys already answers to it: refuse rather than
        // leave two features racing for one press.
        if let conflict = GlobalShortcutRole.conflict(for: next, excluding: nil) {
            errorText = String(format: l10n.s.shortcutConflictFormat, conflict.title(l10n.s))
            return
        }
        rawValue = next.storageValue
        errorText = nil
        owner.syncWithPreferences()
    }
}
