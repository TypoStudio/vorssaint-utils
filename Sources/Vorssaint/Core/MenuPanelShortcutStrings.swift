// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

struct MenuPanelShortcutStrings {
    let title: String
    let caption: String

    static func localized(_ language: AppLanguage) -> MenuPanelShortcutStrings {
        switch language {
        case .enUS: return .init(title: "Open menu bar panel", caption: "Opens or closes Vorssaint’s menu bar panel from anywhere.")
        case .nl: return .init(title: "Open menubalkpaneel", caption: "Opent of sluit het menubalkpaneel van Vorssaint vanaf elke plek.")
        case .ca: return .init(title: "Obre el tauler de la barra de menús", caption: "Obre o tanca el tauler del Vorssaint a la barra de menús des de qualsevol lloc.")
        case .cs: return .init(title: "Otevřít panel v řádku nabídek", caption: "Otevře nebo zavře panel Vorssaint v řádku nabídek odkudkoli.")
        case .ptBR: return .init(title: "Abrir painel da barra de menus", caption: "Abre ou fecha o painel do Vorssaint na barra de menus de qualquer lugar.")
        case .tr: return .init(title: "Menü çubuğu panelini aç", caption: "Vorssaint’in menü çubuğu panelini her yerden açar veya kapatır.")
        case .ru: return .init(title: "Открыть панель в строке меню", caption: "Открывает или закрывает панель Vorssaint в строке меню откуда угодно.")
        case .es: return .init(title: "Abrir panel de la barra de menús", caption: "Abre o cierra el panel de Vorssaint en la barra de menús desde cualquier lugar.")
        case .sk: return .init(title: "Otvoriť panel na lište menu", caption: "Otvorí alebo zatvorí panel Vorssaint na lište menu odkiaľkoľvek.")
        case .de: return .init(title: "Menüleistenbereich öffnen", caption: "Öffnet oder schließt den Menüleistenbereich von Vorssaint von überall.")
        case .fr: return .init(title: "Ouvrir le panneau de la barre des menus", caption: "Ouvre ou ferme le panneau de Vorssaint dans la barre des menus, où que vous soyez.")
        case .it: return .init(title: "Apri il pannello della barra dei menu", caption: "Apre o chiude il pannello di Vorssaint nella barra dei menu da qualsiasi punto.")
        case .ja: return .init(title: "メニューバーのパネルを開く", caption: "どこからでも Vorssaint のメニューバーのパネルを開閉します。")
        case .ko: return .init(title: "메뉴 막대 패널 열기", caption: "어디서든 Vorssaint의 메뉴 막대 패널을 열거나 닫습니다.")
        case .uk: return .init(title: "Відкрити панель у рядку меню", caption: "Відкриває або закриває панель Vorssaint у рядку меню звідусіль.")
        case .zhHans: return .init(title: "打开菜单栏面板", caption: "在任何地方打开或关闭 Vorssaint 的菜单栏面板。")
        case .zhTW: return .init(title: "打開選單列面板", caption: "在任何地方打開或關閉 Vorssaint 的選單列面板。")
        case .zhHK: return .init(title: "打開選單列面板", caption: "在任何地方打開或關閉 Vorssaint 的選單列面板。")
        }
    }
}
