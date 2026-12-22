// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

struct QuitProtectionStrings {
    let name: String
    let description: String
    let intro: String
    let enabled: String
    let enabledCaption: String
    let mode: String
    let hold: String
    let doublePress: String
    let extraModifier: String
    let holdDuration: String
    let doublePressInterval: String
    let modifier: String
    let appScope: String
    let allApps: String
    let selectedOnly: String
    let allExceptSelected: String
    let exceptions: String
    let noExceptions: String
    let addApp: String
    let feedback: String
    let accessibilityCaption: String
    /// What Secure Input does to this feature, by what is known of its holder.
    let secureInputHeldFormat: String
    let secureInputUnattributed: String
    let secureInputUnidentified: String
    let holdQuitHUDFormat: String
    let holdCloseHUDFormat: String
    let doubleQuitHUDFormat: String
    let doubleCloseHUDFormat: String
    let extraQuitHUDFormat: String
    let extraCloseHUDFormat: String
    let cancelHint: String
    let releaseHint: String
    let shiftKey: String
    let optionKey: String
    let controlKey: String

    func holdHUDFormat(for shortcut: QuitProtectionShortcut) -> String {
        shortcut == .quit ? holdQuitHUDFormat : holdCloseHUDFormat
    }

    func doubleHUDFormat(for shortcut: QuitProtectionShortcut) -> String {
        shortcut == .quit ? doubleQuitHUDFormat : doubleCloseHUDFormat
    }

    func extraHUDFormat(for shortcut: QuitProtectionShortcut) -> String {
        shortcut == .quit ? extraQuitHUDFormat : extraCloseHUDFormat
    }

    static func make(_ language: AppLanguage) -> QuitProtectionStrings {
        FeatureStrings.quitProtection(language)
    }
}

extension FeatureStrings {
    static func quitProtection(_ language: AppLanguage) -> QuitProtectionStrings {
        switch language {
        case .enUS: return .enUS
        case .nl: return .nl
        case .ptBR: return .ptBR
        case .tr: return .tr
        case .ru: return .ru
        case .es: return .es
        case .ca: return .ca
        case .sk: return .sk
        case .cs: return .cs
        case .de: return .de
        case .fr: return .fr
        case .it: return .it
        case .ja: return .ja
        case .ko: return .ko
        case .zhHans: return .zhHans
        case .zhTW: return .zhTW
        case .zhHK: return .zhHK
        case .uk: return .uk
        }
    }
}

extension QuitProtectionStrings {
    static let enUS = QuitProtectionStrings(
        name: "Quit & close protection",
        description: "Protects ⌘Q and ⌘W from accidental presses",
        intro: "Configure each shortcut independently. The original action passes only after the selected confirmation.",
        enabled: "Protect this shortcut",
        enabledCaption: "Other Command shortcuts continue to work normally.",
        mode: "Confirmation mode",
        hold: "Hold to confirm",
        doublePress: "Double press",
        extraModifier: "Require extra modifier",
        holdDuration: "Hold duration",
        doublePressInterval: "Double press interval",
        modifier: "Extra modifier",
        appScope: "Applications",
        allApps: "All applications",
        selectedOnly: "Selected applications only",
        allExceptSelected: "All except selected applications",
        exceptions: "Selected applications",
        noExceptions: "No applications selected",
        addApp: "Add application…",
        feedback: "Show visual feedback",
        accessibilityCaption: "Protection uses Accessibility to observe only ⌘Q and ⌘W globally.",
        secureInputHeldFormat: "%@ was the active app when Secure Input turned on and may be holding it. Until it turns off, macOS hides your keys from Vorssaint, so ⌘Q and ⌘W reach apps unprotected. Leaving its password field or quitting it releases it.",
        secureInputUnattributed: "The app holding it is not known. Until it turns off, macOS hides your keys from Vorssaint, so ⌘Q and ⌘W reach apps unprotected. Leaving an open password field, or logging out and back in, releases it.",
        secureInputUnidentified: "The app holding it could not be identified. Until it turns off, macOS hides your keys from Vorssaint, so ⌘Q and ⌘W reach apps unprotected. Locking the screen and unlocking it often releases one left on by the login window.",
        holdQuitHUDFormat: "Hold %@ to quit",
        holdCloseHUDFormat: "Hold %@ to close",
        doubleQuitHUDFormat: "Press %@ again to quit",
        doubleCloseHUDFormat: "Press %@ again to close",
        extraQuitHUDFormat: "Use %@ to quit",
        extraCloseHUDFormat: "Use %@ to close",
        cancelHint: "Esc cancels",
        releaseHint: "Release to confirm",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let nl = QuitProtectionStrings(
        name: "Bescherming tegen stoppen en sluiten",
        description: "Beschermt ⌘Q en ⌘W tegen onbedoeld indrukken",
        intro: "Configureer elke sneltoets afzonderlijk. De oorspronkelijke actie wordt pas na de gekozen bevestiging doorgegeven.",
        enabled: "Bescherm deze sneltoets",
        enabledCaption: "Andere Command-sneltoetsen blijven normaal werken.",
        mode: "Bevestigingsmodus",
        hold: "Houd ingedrukt om te bevestigen",
        doublePress: "Druk tweemaal",
        extraModifier: "Vereis extra speciale toets",
        holdDuration: "Vasthoudduur",
        doublePressInterval: "Interval voor dubbel drukken",
        modifier: "Extra speciale toets",
        appScope: "Apps",
        allApps: "Alle apps",
        selectedOnly: "Alleen geselecteerde apps",
        allExceptSelected: "Alle behalve geselecteerde apps",
        exceptions: "Geselecteerde apps",
        noExceptions: "Geen apps geselecteerd",
        addApp: "Voeg app toe…",
        feedback: "Toon visuele feedback",
        accessibilityCaption: "De bescherming gebruikt Toegankelijkheid om alleen ⌘Q en ⌘W overal te volgen.",
        secureInputHeldFormat: "%@ was de actieve app toen beveiligde invoer werd ingeschakeld en houdt het mogelijk vast. Totdat dit uitstaat, verbergt macOS je toetsaanslagen voor Vorssaint en komen ⌘Q en ⌘W onbeschermd bij apps aan. Verlaat het wachtwoordveld of stop de app om dit vrij te geven.",
        secureInputUnattributed: "De app die dit vasthoudt, is niet bekend. Totdat dit uitstaat, verbergt macOS je toetsaanslagen voor Vorssaint en komen ⌘Q en ⌘W onbeschermd bij apps aan. Verlaat een open wachtwoordveld of log uit en weer in om dit op te heffen.",
        secureInputUnidentified: "De app die dit vasthoudt, kon niet worden herkend. Totdat dit uitstaat, verbergt macOS je toetsaanslagen voor Vorssaint en komen ⌘Q en ⌘W onbeschermd bij apps aan. Als het inlogvenster dit heeft laten aanstaan, helpt het vaak om het scherm te vergrendelen en weer te ontgrendelen.",
        holdQuitHUDFormat: "Houd %@ ingedrukt om te stoppen",
        holdCloseHUDFormat: "Houd %@ ingedrukt om te sluiten",
        doubleQuitHUDFormat: "Druk opnieuw op %@ om te stoppen",
        doubleCloseHUDFormat: "Druk opnieuw op %@ om te sluiten",
        extraQuitHUDFormat: "Gebruik %@ om te stoppen",
        extraCloseHUDFormat: "Gebruik %@ om te sluiten",
        cancelHint: "Esc annuleert",
        releaseHint: "Laat los om te bevestigen",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let ptBR = QuitProtectionStrings(
        name: "Proteção de encerramento",
        description: "Protege ⌘Q e ⌘W contra toques acidentais",
        intro: "Configure cada atalho separadamente. A ação original só passa depois da confirmação escolhida.",
        enabled: "Proteger este atalho",
        enabledCaption: "Outros atalhos com Command continuam funcionando normalmente.",
        mode: "Modo de confirmação",
        hold: "Segurar para confirmar",
        doublePress: "Pressionar duas vezes",
        extraModifier: "Exigir modificador extra",
        holdDuration: "Tempo pressionado",
        doublePressInterval: "Intervalo entre pressões",
        modifier: "Modificador extra",
        appScope: "Aplicativos",
        allApps: "Todos os aplicativos",
        selectedOnly: "Somente aplicativos selecionados",
        allExceptSelected: "Todos, exceto os selecionados",
        exceptions: "Aplicativos selecionados",
        noExceptions: "Nenhum aplicativo selecionado",
        addApp: "Adicionar aplicativo…",
        feedback: "Mostrar feedback visual",
        accessibilityCaption: "A proteção usa Acessibilidade para observar apenas ⌘Q e ⌘W globalmente.",
        secureInputHeldFormat: "%@ era o app ativo quando a Entrada Segura foi ativada e pode estar mantendo-a. Até que ela seja desativada, o macOS esconde suas teclas do Vorssaint, e ⌘Q e ⌘W chegam aos apps sem proteção. Sair do campo de senha ou encerrar o app a libera.",
        secureInputUnattributed: "Não se sabe qual app a está mantendo. Até que ela seja desativada, o macOS esconde suas teclas do Vorssaint, e ⌘Q e ⌘W chegam aos apps sem proteção. Sair de um campo de senha aberto, ou encerrar a sessão e entrar novamente, a libera.",
        secureInputUnidentified: "Não foi possível identificar o app que a está mantendo. Até que ela seja desativada, o macOS esconde suas teclas do Vorssaint, e ⌘Q e ⌘W chegam aos apps sem proteção. Bloquear e desbloquear a tela costuma liberar a que a janela de login deixou ativa.",
        holdQuitHUDFormat: "Segure %@ para encerrar",
        holdCloseHUDFormat: "Segure %@ para fechar",
        doubleQuitHUDFormat: "Pressione %@ novamente para encerrar",
        doubleCloseHUDFormat: "Pressione %@ novamente para fechar",
        extraQuitHUDFormat: "Use %@ para encerrar",
        extraCloseHUDFormat: "Use %@ para fechar",
        cancelHint: "Esc cancela",
        releaseHint: "Solte para confirmar",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let es = QuitProtectionStrings(
        name: "Protección de cierre",
        description: "Protege ⌘Q y ⌘W contra pulsaciones accidentales",
        intro: "Configura cada atajo de forma independiente. La acción original solo se ejecuta tras la confirmación elegida.",
        enabled: "Proteger este atajo",
        enabledCaption: "Otros atajos con Command siguen funcionando con normalidad.",
        mode: "Modo de confirmación",
        hold: "Mantener para confirmar",
        doublePress: "Pulsar dos veces",
        extraModifier: "Requerir modificador adicional",
        holdDuration: "Tiempo de pulsación",
        doublePressInterval: "Intervalo entre pulsaciones",
        modifier: "Modificador adicional",
        appScope: "Aplicaciones",
        allApps: "Todas las aplicaciones",
        selectedOnly: "Solo aplicaciones seleccionadas",
        allExceptSelected: "Todas excepto las seleccionadas",
        exceptions: "Aplicaciones seleccionadas",
        noExceptions: "Ninguna aplicación seleccionada",
        addApp: "Añadir aplicación…",
        feedback: "Mostrar respuesta visual",
        accessibilityCaption: "La protección utiliza Accesibilidad para supervisar solo ⌘Q y ⌘W de forma global.",
        secureInputHeldFormat: "%@ era la app activa cuando se activó la entrada segura y puede estar reteniéndola. Hasta que se desactive, macOS oculta tus teclas a Vorssaint, así que ⌘Q y ⌘W llegan a las apps sin protección. Salir de su campo de contraseña o cerrarla la libera.",
        secureInputUnattributed: "No se sabe qué app la está reteniendo. Hasta que se desactive, macOS oculta tus teclas a Vorssaint, así que ⌘Q y ⌘W llegan a las apps sin protección. Salir de un campo de contraseña abierto, o cerrar sesión y volver a entrar, la libera.",
        secureInputUnidentified: "No se ha podido identificar la app que la está reteniendo. Hasta que se desactive, macOS oculta tus teclas a Vorssaint, así que ⌘Q y ⌘W llegan a las apps sin protección. Bloquear y desbloquear la pantalla suele liberar la que deja activa la ventana de inicio de sesión.",
        holdQuitHUDFormat: "Mantén %@ para salir",
        holdCloseHUDFormat: "Mantén %@ para cerrar",
        doubleQuitHUDFormat: "Pulsa %@ de nuevo para salir",
        doubleCloseHUDFormat: "Pulsa %@ de nuevo para cerrar",
        extraQuitHUDFormat: "Usa %@ para salir",
        extraCloseHUDFormat: "Usa %@ para cerrar",
        cancelHint: "Esc cancela",
        releaseHint: "Suelta para confirmar",
        shiftKey: "Mayúsculas",
        optionKey: "Opción",
        controlKey: "Control"
    )

    static let ca = QuitProtectionStrings(
        name: "Protecció de sortida",
        description: "Protegeix ⌘Q i ⌘W de les premudes accidentals",
        intro: "Configura cada drecera per separat. L’acció original només s’executa després de la confirmació seleccionada.",
        enabled: "Protegeix aquesta drecera",
        enabledCaption: "Les altres dreceres amb la tecla Ordre continuen funcionant amb normalitat.",
        mode: "Mode de confirmació",
        hold: "Mantén premut per confirmar",
        doublePress: "Prem dues vegades",
        extraModifier: "Requereix una tecla de modificació addicional",
        holdDuration: "Durada de la premuda",
        doublePressInterval: "Interval entre premudes",
        modifier: "Tecla de modificació addicional",
        appScope: "Apps",
        allApps: "Totes les apps",
        selectedOnly: "Només les apps seleccionades",
        allExceptSelected: "Totes excepte les seleccionades",
        exceptions: "Apps seleccionades",
        noExceptions: "Cap app seleccionada",
        addApp: "Afegeix una app…",
        feedback: "Mostra una resposta visual",
        accessibilityCaption: "La protecció utilitza el permís d’Accessibilitat per observar només ⌘Q i ⌘W a tot el sistema.",
        secureInputHeldFormat: "%@ era l’app activa quan es va activar l’entrada segura i potser la reté. Fins que es desactivi, el macOS amaga les teves tecles al Vorssaint, de manera que ⌘Q i ⌘W arriben a les apps sense protecció. Surt del camp de contrasenya o de l’app per alliberar-la.",
        secureInputUnattributed: "No se sap quina app la reté. Fins que es desactivi, el macOS amaga les teves tecles al Vorssaint, de manera que ⌘Q i ⌘W arriben a les apps sense protecció. Surt del camp de contrasenya obert, o bé tanca la sessió i torna a iniciar-la, per alliberar-la.",
        secureInputUnidentified: "No s’ha pogut identificar l’app que la reté. Fins que es desactivi, el macOS amaga les teves tecles al Vorssaint, de manera que ⌘Q i ⌘W arriben a les apps sense protecció. Bloquejar i desbloquejar la pantalla sovint allibera la que ha deixat activa la finestra d’inici de sessió.",
        holdQuitHUDFormat: "Mantén premut %@ per sortir",
        holdCloseHUDFormat: "Mantén premut %@ per tancar",
        doubleQuitHUDFormat: "Prem %@ de nou per sortir",
        doubleCloseHUDFormat: "Prem %@ de nou per tancar",
        extraQuitHUDFormat: "Fes servir %@ per sortir",
        extraCloseHUDFormat: "Fes servir %@ per tancar",
        cancelHint: "Esc per cancel·lar",
        releaseHint: "Deixa anar per confirmar",
        shiftKey: "Majúscules",
        optionKey: "Opció",
        controlKey: "Control"
    )

    static let sk = QuitProtectionStrings(
        name: "Ochrana pred ukončením a zatvorením",
        description: "Chráni ⌘Q a ⌘W pred náhodným stlačením",
        intro: "Nastavte každú skratku samostatne. Pôvodná akcia sa vykoná až po zvolenom potvrdení.",
        enabled: "Chrániť túto skratku",
        enabledCaption: "Ostatné skratky s Command fungujú bez zmeny.",
        mode: "Režim potvrdenia",
        hold: "Podržať na potvrdenie",
        doublePress: "Dvojité stlačenie",
        extraModifier: "Vyžadovať ďalší modifikátor",
        holdDuration: "Doba podržania",
        doublePressInterval: "Interval medzi stlačeniami",
        modifier: "Ďalší modifikátor",
        appScope: "Aplikácie",
        allApps: "Všetky aplikácie",
        selectedOnly: "Iba vybrané aplikácie",
        allExceptSelected: "Všetky okrem vybraných aplikácií",
        exceptions: "Vybrané aplikácie",
        noExceptions: "Nie sú vybrané žiadne aplikácie",
        addApp: "Pridať aplikáciu…",
        feedback: "Zobraziť vizuálnu spätnú väzbu",
        accessibilityCaption: "Ochrana používa Prístupnosť na sledovanie iba ⌘Q a ⌘W globálne.",
        secureInputHeldFormat: "%@ bola aktívna aplikácia, keď sa zapol zabezpečený vstup, a môže ho držať. Kým sa nevypne, macOS skrýva vaše klávesy pred Vorssaint, takže ⌘Q a ⌘W sa dostanú do aplikácií bez ochrany. Odchod z jej poľa na heslo alebo jej ukončenie ho uvoľní.",
        secureInputUnattributed: "Nie je známe, ktorá aplikácia ho drží. Kým sa nevypne, macOS skrýva vaše klávesy pred Vorssaint, takže ⌘Q a ⌘W sa dostanú do aplikácií bez ochrany. Uvoľní ho odchod z otvoreného poľa na heslo alebo odhlásenie a opätovné prihlásenie.",
        secureInputUnidentified: "Aplikáciu, ktorá ho drží, sa nepodarilo identifikovať. Kým sa nevypne, macOS skrýva vaše klávesy pred Vorssaint, takže ⌘Q a ⌘W sa dostanú do aplikácií bez ochrany. Zamknutie a odomknutie obrazovky často uvoľní ten, ktorý ponechalo prihlasovacie okno.",
        holdQuitHUDFormat: "Podržte %@ na ukončenie",
        holdCloseHUDFormat: "Podržte %@ na zatvorenie",
        doubleQuitHUDFormat: "Stlačte %@ znova na ukončenie",
        doubleCloseHUDFormat: "Stlačte %@ znova na zatvorenie",
        extraQuitHUDFormat: "Použite %@ na ukončenie",
        extraCloseHUDFormat: "Použite %@ na zatvorenie",
        cancelHint: "Esc zruší",
        releaseHint: "Uvoľnením potvrdíte",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let cs = QuitProtectionStrings(
        name: "Ochrana před ukončením a zavřením",
        description: "Chrání ⌘Q a ⌘W před náhodným stisknutím",
        intro: "Nastavte každou zkratku samostatně. Původní akce se provede až po zvoleném potvrzení.",
        enabled: "Chránit tuto zkratku",
        enabledCaption: "Ostatní zkratky s Command fungují beze změny.",
        mode: "Režim potvrzení",
        hold: "Podržet pro potvrzení",
        doublePress: "Dvojité stisknutí",
        extraModifier: "Vyžadovat další modifikátor",
        holdDuration: "Doba podržení",
        doublePressInterval: "Interval mezi stisky",
        modifier: "Další modifikátor",
        appScope: "Aplikace",
        allApps: "Všechny aplikace",
        selectedOnly: "Pouze vybrané aplikace",
        allExceptSelected: "Všechny kromě vybraných aplikací",
        exceptions: "Vybrané aplikace",
        noExceptions: "Nejsou vybrány žádné aplikace",
        addApp: "Přidat aplikaci…",
        feedback: "Zobrazit vizuální zpětnou vazbu",
        accessibilityCaption: "Ochrana používá Zpřístupnění ke sledování pouze ⌘Q a ⌘W globálně.",
        secureInputHeldFormat: "Když se zabezpečené zadávání zapnulo, aktivní aplikací byla %@ a možná ho drží. Dokud je zapnuté, macOS skrývá stisknuté klávesy před Vorssaint, takže ⌘Q a ⌘W se k aplikacím dostanou bez ochrany. Opusťte její pole s heslem nebo ji ukončete, aby ho uvolnila.",
        secureInputUnattributed: "Není známo, která aplikace ho drží. Dokud je zapnuté, macOS skrývá stisknuté klávesy před Vorssaint, takže ⌘Q a ⌘W se k aplikacím dostanou bez ochrany. Opusťte otevřené pole s heslem nebo se odhlaste a znovu přihlaste, aby se uvolnilo.",
        secureInputUnidentified: "Aplikaci, která ho drží, se nepodařilo identifikovat. Dokud je zapnuté, macOS skrývá stisknuté klávesy před Vorssaint, takže ⌘Q a ⌘W se k aplikacím dostanou bez ochrany. Zamknutí a odemknutí obrazovky často uvolní zadávání, které nechalo zapnuté přihlašovací okno.",
        holdQuitHUDFormat: "Podržte %@ pro ukončení",
        holdCloseHUDFormat: "Podržte %@ pro zavření",
        doubleQuitHUDFormat: "Stiskněte %@ znovu pro ukončení",
        doubleCloseHUDFormat: "Stiskněte %@ znovu pro zavření",
        extraQuitHUDFormat: "Použijte %@ pro ukončení",
        extraCloseHUDFormat: "Použijte %@ pro zavření",
        cancelHint: "Esc zruší",
        releaseHint: "Uvolněním potvrdíte",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let de = QuitProtectionStrings(
        name: "Beenden- & Schließen-Schutz",
        description: "Schützt ⌘Q und ⌘W vor versehentlichem Drücken",
        intro: "Konfigurieren Sie jeden Kurzbefehl unabhängig. Die ursprüngliche Aktion wird erst nach der Bestätigung ausgeführt.",
        enabled: "Diesen Kurzbefehl schützen",
        enabledCaption: "Andere Befehle mit der Command-Taste funktionieren weiterhin normal.",
        mode: "Bestätigungsmodus",
        hold: "Halten zum Bestätigen",
        doublePress: "Zweimal drücken",
        extraModifier: "Zusätzliche Sondertaste erfordern",
        holdDuration: "Haltedauer",
        doublePressInterval: "Intervall zwischen Betätigungen",
        modifier: "Zusätzliche Sondertaste",
        appScope: "Programme",
        allApps: "Alle Programme",
        selectedOnly: "Nur ausgewählte Programme",
        allExceptSelected: "Alle außer ausgewählten Programmen",
        exceptions: "Ausgewählte Programme",
        noExceptions: "Keine Programme ausgewählt",
        addApp: "Programm hinzufügen…",
        feedback: "Visuelles Feedback anzeigen",
        accessibilityCaption: "Der Schutz nutzt Bedienungshilfen, um nur ⌘Q und ⌘W global zu überwachen.",
        secureInputHeldFormat: "%@ war die aktive App, als die sichere Eingabe aktiviert wurde, und hält sie möglicherweise. Bis sie endet, verbirgt macOS deine Tasten vor Vorssaint, sodass ⌘Q und ⌘W ungeschützt bei den Apps ankommen. Das Verlassen ihres Passwortfelds oder das Beenden der App gibt sie frei.",
        secureInputUnattributed: "Welche App sie hält, ist nicht bekannt. Bis sie endet, verbirgt macOS deine Tasten vor Vorssaint, sodass ⌘Q und ⌘W ungeschützt bei den Apps ankommen. Das Verlassen eines offenen Passwortfelds oder Ab- und erneutes Anmelden gibt sie frei.",
        secureInputUnidentified: "Die App, die sie hält, konnte nicht identifiziert werden. Bis sie endet, verbirgt macOS deine Tasten vor Vorssaint, sodass ⌘Q und ⌘W ungeschützt bei den Apps ankommen. Den Bildschirm zu sperren und wieder zu entsperren gibt eine vom Anmeldefenster hinterlassene oft frei.",
        holdQuitHUDFormat: "%@ halten zum Beenden",
        holdCloseHUDFormat: "%@ halten zum Schließen",
        doubleQuitHUDFormat: "%@ erneut drücken zum Beenden",
        doubleCloseHUDFormat: "%@ erneut drücken zum Schließen",
        extraQuitHUDFormat: "%@ verwenden zum Beenden",
        extraCloseHUDFormat: "%@ verwenden zum Schließen",
        cancelHint: "Esc bricht ab",
        releaseHint: "Loslassen zum Bestätigen",
        shiftKey: "Umschalttaste",
        optionKey: "Wahltaste",
        controlKey: "Control"
    )

    static let fr = QuitProtectionStrings(
        name: "Protection fermeture et quitter",
        description: "Protège ⌘Q et ⌘W contre les frappes accidentelles",
        intro: "Configurez chaque raccourci indépendamment. L’action originale ne passe qu’après la confirmation choisie.",
        enabled: "Protéger ce raccourci",
        enabledCaption: "Les autres raccourcis avec Command continuent de fonctionner normalement.",
        mode: "Mode de confirmation",
        hold: "Maintenir pour confirmer",
        doublePress: "Appuyer deux fois",
        extraModifier: "Exiger une touche de modification",
        holdDuration: "Durée de maintien",
        doublePressInterval: "Intervalle entre les frappes",
        modifier: "Touche de modification",
        appScope: "Applications",
        allApps: "Toutes les applications",
        selectedOnly: "Applications sélectionnées uniquement",
        allExceptSelected: "Toutes sauf les applications sélectionnées",
        exceptions: "Applications sélectionnées",
        noExceptions: "Aucune application sélectionnée",
        addApp: "Ajouter une application…",
        feedback: "Afficher le retour visuel",
        accessibilityCaption: "La protection utilise Accessibilité pour observer uniquement ⌘Q et ⌘W globalement.",
        secureInputHeldFormat: "%@ était l’app active quand la saisie sécurisée s’est activée et la maintient peut-être. Tant qu’elle reste active, macOS cache vos touches à Vorssaint, et ⌘Q et ⌘W atteignent les apps sans protection. Quitter son champ de mot de passe ou quitter l’app la libère.",
        secureInputUnattributed: "On ne sait pas quelle app la maintient. Tant qu’elle reste active, macOS cache vos touches à Vorssaint, et ⌘Q et ⌘W atteignent les apps sans protection. Quitter un champ de mot de passe ouvert, ou fermer la session et la rouvrir, la libère.",
        secureInputUnidentified: "L’app qui la maintient n’a pas pu être identifiée. Tant qu’elle reste active, macOS cache vos touches à Vorssaint, et ⌘Q et ⌘W atteignent les apps sans protection. Verrouiller puis déverrouiller l’écran libère souvent celle laissée par la fenêtre de connexion.",
        holdQuitHUDFormat: "Maintenez %@ pour quitter",
        holdCloseHUDFormat: "Maintenez %@ pour fermer",
        doubleQuitHUDFormat: "Appuyez à nouveau sur %@ pour quitter",
        doubleCloseHUDFormat: "Appuyez à nouveau sur %@ pour fermer",
        extraQuitHUDFormat: "Utilisez %@ pour quitter",
        extraCloseHUDFormat: "Utilisez %@ pour fermer",
        cancelHint: "Échap pour annuler",
        releaseHint: "Relâchez pour confirmer",
        shiftKey: "Maj",
        optionKey: "Option",
        controlKey: "Contrôle"
    )

    static let it = QuitProtectionStrings(
        name: "Protezione chiusura e uscita",
        description: "Protegge ⌘Q e ⌘W da pressioni accidentali",
        intro: "Configura ogni abbreviazione in modo indipendente. L’azione originale viene eseguita solo dopo la conferma.",
        enabled: "Proteggi questa abbreviazione",
        enabledCaption: "Le altre abbreviazioni con Command continuano a funzionare normalmente.",
        mode: "Modalità di conferma",
        hold: "Tieni premuto per confermare",
        doublePress: "Premi due volte",
        extraModifier: "Richiedi modificatore aggiuntivo",
        holdDuration: "Durata della pressione",
        doublePressInterval: "Intervallo tra le pressioni",
        modifier: "Modificatore aggiuntivo",
        appScope: "Applicazioni",
        allApps: "Tutte le applicazioni",
        selectedOnly: "Solo applicazioni selezionate",
        allExceptSelected: "Tutte tranne quelle selezionate",
        exceptions: "Applicazioni selezionate",
        noExceptions: "Nessuna applicazione selezionata",
        addApp: "Aggiungi applicazione…",
        feedback: "Mostra feedback visivo",
        accessibilityCaption: "La protezione usa Accessibilità per osservare solo ⌘Q e ⌘W a livello globale.",
        secureInputHeldFormat: "%@ era l’app attiva quando si è attivato l’inserimento protetto e potrebbe mantenerlo. Finché non si disattiva, macOS nasconde i tuoi tasti a Vorssaint, quindi ⌘Q e ⌘W arrivano alle app senza protezione. Uscire dal suo campo password o chiuderla lo rilascia.",
        secureInputUnattributed: "Non si sa quale app lo stia mantenendo. Finché non si disattiva, macOS nasconde i tuoi tasti a Vorssaint, quindi ⌘Q e ⌘W arrivano alle app senza protezione. Uscire da un campo password aperto, o uscire dalla sessione e rientrare, lo rilascia.",
        secureInputUnidentified: "Non è stato possibile identificare l’app che lo sta mantenendo. Finché non si disattiva, macOS nasconde i tuoi tasti a Vorssaint, quindi ⌘Q e ⌘W arrivano alle app senza protezione. Bloccare e sbloccare lo schermo spesso rilascia quello lasciato attivo dalla finestra di login.",
        holdQuitHUDFormat: "Tieni premuto %@ per uscire",
        holdCloseHUDFormat: "Tieni premuto %@ per chiudere",
        doubleQuitHUDFormat: "Premi di nuovo %@ per uscire",
        doubleCloseHUDFormat: "Premi di nuovo %@ per chiudere",
        extraQuitHUDFormat: "Usa %@ per uscire",
        extraCloseHUDFormat: "Usa %@ per chiudere",
        cancelHint: "Esc annulla",
        releaseHint: "Rilascia per confermare",
        shiftKey: "Maiuscole",
        optionKey: "Opzione",
        controlKey: "Controllo"
    )

    static let tr = QuitProtectionStrings(
        name: "Kapatma ve çıkış koruması",
        description: "⌘Q ve ⌘W kısayollarını yanlışlıkla basılmaya karşı korur",
        intro: "Her kısayolu bağımsız yapılandırın. Asıl eylem yalnızca seçilen onaydan sonra iletilir.",
        enabled: "Bu kısayolu koru",
        enabledCaption: "Diğer Command kısayolları normal şekilde çalışmaya devam eder.",
        mode: "Onay modu",
        hold: "Onaylamak için basılı tutun",
        doublePress: "İki kez basın",
        extraModifier: "Ek niteleyici tuş iste",
        holdDuration: "Basılı tutma süresi",
        doublePressInterval: "Basma aralığı",
        modifier: "Ek niteleyici",
        appScope: "Uygulamalar",
        allApps: "Tüm uygulamalar",
        selectedOnly: "Yalnızca seçilen uygulamalar",
        allExceptSelected: "Seçilenler dışındaki tümü",
        exceptions: "Seçilen uygulamalar",
        noExceptions: "Hiçbir uygulama seçilmedi",
        addApp: "Uygulama ekle…",
        feedback: "Görsel geri bildirim göster",
        accessibilityCaption: "Koruma, yalnızca ⌘Q ve ⌘W tuşlarını izlemek için Erişilebilirlik kullanır.",
        secureInputHeldFormat: "Güvenli giriş açıldığında etkin uygulama %@ idi ve onu açık tutuyor olabilir. Kapanana kadar macOS tuşlarınızı Vorssaint’ten gizler, bu yüzden ⌘Q ve ⌘W uygulamalara korumasız ulaşır. Parola alanından çıkmak veya uygulamayı kapatmak onu serbest bırakır.",
        secureInputUnattributed: "Bunu hangi uygulamanın açık tuttuğu bilinmiyor. Kapanana kadar macOS tuşlarınızı Vorssaint’ten gizler, bu yüzden ⌘Q ve ⌘W uygulamalara korumasız ulaşır. Açık bir parola alanından çıkmak ya da oturumu kapatıp yeniden açmak onu serbest bırakır.",
        secureInputUnidentified: "Bunu açık tutan uygulama belirlenemedi. Kapanana kadar macOS tuşlarınızı Vorssaint’ten gizler, bu yüzden ⌘Q ve ⌘W uygulamalara korumasız ulaşır. Ekranı kilitleyip kilidi açmak, giriş penceresinin açık bıraktığını çoğu zaman serbest bırakır.",
        holdQuitHUDFormat: "Çıkmak için %@ basılı tutun",
        holdCloseHUDFormat: "Kapatmak için %@ basılı tutun",
        doubleQuitHUDFormat: "Çıkmak için tekrar %@ basın",
        doubleCloseHUDFormat: "Kapatmak için tekrar %@ basın",
        extraQuitHUDFormat: "Çıkmak için %@ kullanın",
        extraCloseHUDFormat: "Kapatmak için %@ kullanın",
        cancelHint: "Esc iptal eder",
        releaseHint: "Onaylamak için bırakın",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let ru = QuitProtectionStrings(
        name: "Защита от закрытия",
        description: "Защищает ⌘Q и ⌘W от случайного нажатия",
        intro: "Настройте каждое сочетание отдельно. Исходное действие выполняется только после подтверждения.",
        enabled: "Защитить это сочетание",
        enabledCaption: "Остальные сочетания с Command продолжают работать как обычно.",
        mode: "Режим подтверждения",
        hold: "Удержание для подтверждения",
        doublePress: "Двойное нажатие",
        extraModifier: "Требовать доп. клавишу",
        holdDuration: "Время удержания",
        doublePressInterval: "Интервал между нажатиями",
        modifier: "Дополнительная клавиша",
        appScope: "Приложения",
        allApps: "Все приложения",
        selectedOnly: "Только выбранные приложения",
        allExceptSelected: "Все, кроме выбранных",
        exceptions: "Выбранные приложения",
        noExceptions: "Приложения не выбраны",
        addApp: "Добавить приложение…",
        feedback: "Показывать подсказку",
        accessibilityCaption: "Защита использует Универсальный доступ только для отслеживания ⌘Q и ⌘W.",
        secureInputHeldFormat: "%@ было активным приложением, когда включился безопасный ввод, и может удерживать его. Пока он включён, macOS скрывает ваши нажатия от Vorssaint, и ⌘Q и ⌘W доходят до приложений без защиты. Уход из поля пароля или выход из приложения отключает его.",
        secureInputUnattributed: "Неизвестно, какое приложение удерживает его. Пока он включён, macOS скрывает ваши нажатия от Vorssaint, и ⌘Q и ⌘W доходят до приложений без защиты. Уход из открытого поля пароля или выход из системы и повторный вход отключают его.",
        secureInputUnidentified: "Не удалось определить приложение, которое удерживает его. Пока он включён, macOS скрывает ваши нажатия от Vorssaint, и ⌘Q и ⌘W доходят до приложений без защиты. Блокировка и разблокировка экрана часто отключает ввод, оставленный окном входа.",
        holdQuitHUDFormat: "Удерживайте %@ для выхода",
        holdCloseHUDFormat: "Удерживайте %@ для закрытия",
        doubleQuitHUDFormat: "Нажмите %@ ещё раз для выхода",
        doubleCloseHUDFormat: "Нажмите %@ ещё раз для закрытия",
        extraQuitHUDFormat: "Используйте %@ для выхода",
        extraCloseHUDFormat: "Используйте %@ для закрытия",
        cancelHint: "Esc отменяет",
        releaseHint: "Отпустите для подтверждения",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let ja = QuitProtectionStrings(
        name: "終了・閉じるの誤操作防止",
        description: "⌘Q と ⌘W の誤入力を防止します",
        intro: "ショートカットごとに個別に設定できます。確認操作を行ってから元の操作が実行されます。",
        enabled: "このショートカットを保護",
        enabledCaption: "その他の Command ショートカットは通常どおり動作します。",
        mode: "確認モード",
        hold: "長押しで確認",
        doublePress: "2回押して確認",
        extraModifier: "追加の修飾キーを要求",
        holdDuration: "長押し時間",
        doublePressInterval: "連続入力の間隔",
        modifier: "追加の修飾キー",
        appScope: "対象アプリケーション",
        allApps: "すべてのアプリケーション",
        selectedOnly: "選択したアプリケーションのみ",
        allExceptSelected: "選択したアプリケーション以外すべて",
        exceptions: "選択したアプリケーション",
        noExceptions: "アプリケーションが選択されていません",
        addApp: "アプリケーションを追加…",
        feedback: "視覚的フィードバックを表示",
        accessibilityCaption: "この機能はアクセシビリティを使用して ⌘Q と ⌘W のみをグローバルに監視します。",
        secureInputHeldFormat: "セキュア入力がオンになったとき %@ がアクティブで、このアプリが保持している可能性があります。オフになるまで macOS はキー入力を Vorssaint から隠すため、⌘Q と ⌘W は保護されずにアプリに届きます。パスワードフィールドから移動するか、アプリを終了すると解除されます。",
        secureInputUnattributed: "保持しているアプリが不明です。オフになるまで macOS はキー入力を Vorssaint から隠すため、⌘Q と ⌘W は保護されずにアプリに届きます。開いているパスワードフィールドから移動するか、ログアウトして再ログインすると解除されます。",
        secureInputUnidentified: "保持しているアプリを特定できません。オフになるまで macOS はキー入力を Vorssaint から隠すため、⌘Q と ⌘W は保護されずにアプリに届きます。ログインウインドウが残したものは、画面をロックして解除すると解除されることがよくあります。",
        holdQuitHUDFormat: "終了するには %@ を長押し",
        holdCloseHUDFormat: "閉じるには %@ を長押し",
        doubleQuitHUDFormat: "終了するにはもう一度 %@ を入力",
        doubleCloseHUDFormat: "閉じるにはもう一度 %@ を入力",
        extraQuitHUDFormat: "終了するには %@ を使用",
        extraCloseHUDFormat: "閉じるには %@ を使用",
        cancelHint: "Esc でキャンセル",
        releaseHint: "離して確認",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let ko = QuitProtectionStrings(
        name: "종료 및 닫기 보호",
        description: "⌘Q 및 ⌘W의 실수 입력을 방지합니다",
        intro: "각 단축키를 개별적으로 설정합니다. 선택한 확인 동작을 완료해야 원래 동작이 실행됩니다.",
        enabled: "이 단축키 보호",
        enabledCaption: "다른 Command 단축키는 정상적으로 작동합니다.",
        mode: "확인 방식",
        hold: "길게 눌러 확인",
        doublePress: "두 번 눌러 확인",
        extraModifier: "추가 보조 키 필요",
        holdDuration: "길게 누르는 시간",
        doublePressInterval: "입력 간격",
        modifier: "추가 보조 키",
        appScope: "응용 프로그램",
        allApps: "모든 응용 프로그램",
        selectedOnly: "선택한 응용 프로그램만",
        allExceptSelected: "선택한 응용 프로그램 제외 전체",
        exceptions: "선택한 응용 프로그램",
        noExceptions: "선택된 응용 프로그램 없음",
        addApp: "응용 프로그램 추가…",
        feedback: "시각적 피드백 표시",
        accessibilityCaption: "이 기능은 손쉬운 사용을 사용하여 ⌘Q 및 ⌘W만 전역적으로 감지합니다.",
        secureInputHeldFormat: "보안 입력이 켜질 때 %@이(가) 활성 앱이었으며, 이 앱이 보안 입력을 유지하고 있을 수 있습니다. 보안 입력이 꺼질 때까지 macOS가 키 입력을 Vorssaint에 보여 주지 않아 ⌘Q와 ⌘W가 보호 없이 앱에 바로 전달됩니다. 암호 필드에서 포커스를 옮기거나 앱을 종료하면 해제됩니다.",
        secureInputUnattributed: "보안 입력을 유지하는 앱을 알 수 없습니다. 보안 입력이 꺼질 때까지 macOS가 키 입력을 Vorssaint에 보여 주지 않아 ⌘Q와 ⌘W가 보호 없이 앱에 바로 전달됩니다. 열려 있는 암호 필드에서 포커스를 옮기거나 로그아웃한 후 다시 로그인하면 해제됩니다.",
        secureInputUnidentified: "보안 입력을 유지하는 앱을 확인할 수 없습니다. 보안 입력이 꺼질 때까지 macOS가 키 입력을 Vorssaint에 보여 주지 않아 ⌘Q와 ⌘W가 보호 없이 앱에 바로 전달됩니다. 로그인 화면이 남긴 보안 입력은 화면을 잠갔다가 풀면 대개 해제됩니다.",
        holdQuitHUDFormat: "종료하려면 %@ 길게 누르기",
        holdCloseHUDFormat: "닫으려면 %@ 길게 누르기",
        doubleQuitHUDFormat: "종료하려면 %@ 다시 누르기",
        doubleCloseHUDFormat: "닫으려면 %@ 다시 누르기",
        extraQuitHUDFormat: "종료하려면 %@ 사용",
        extraCloseHUDFormat: "닫으려면 %@ 사용",
        cancelHint: "Esc 취소",
        releaseHint: "손을 떼어 확인",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let zhHans = QuitProtectionStrings(
        name: "退出与关闭保护",
        description: "防止误按 ⌘Q 和 ⌘W",
        intro: "可单独配置每个快捷键。仅在完成选定的确认操作后才执行原操作。",
        enabled: "保护此快捷键",
        enabledCaption: "其他 Command 快捷键仍可正常使用。",
        mode: "确认模式",
        hold: "按住以确认",
        doublePress: "连按两次",
        extraModifier: "需要额外修饰键",
        holdDuration: "按住时长",
        doublePressInterval: "连按间隔",
        modifier: "额外修饰键",
        appScope: "App",
        allApps: "所有 App",
        selectedOnly: "仅所选 App",
        allExceptSelected: "除所选外的所有 App",
        exceptions: "所选 App",
        noExceptions: "未选择任何 App",
        addApp: "添加 App…",
        feedback: "显示视觉反馈",
        accessibilityCaption: "该保护功能使用辅助功能仅全局监听 ⌘Q 和 ⌘W。",
        secureInputHeldFormat: "安全输入打开时 %@ 是活跃 App，可能正在占用它。在它关闭前，macOS 会对 Vorssaint 隐藏你的按键，因此 ⌘Q 和 ⌘W 会不受保护地直接传给 App。离开其密码栏或退出该 App 即可解除。",
        secureInputUnattributed: "不知道是哪个 App 在占用它。在它关闭前，macOS 会对 Vorssaint 隐藏你的按键，因此 ⌘Q 和 ⌘W 会不受保护地直接传给 App。离开打开的密码栏，或注销后重新登录即可解除。",
        secureInputUnidentified: "无法识别占用它的 App。在它关闭前，macOS 会对 Vorssaint 隐藏你的按键，因此 ⌘Q 和 ⌘W 会不受保护地直接传给 App。由登录窗口遗留的安全输入，锁定屏幕后再解锁通常即可解除。",
        holdQuitHUDFormat: "按住 %@ 以退出",
        holdCloseHUDFormat: "按住 %@ 以关闭",
        doubleQuitHUDFormat: "再次按 %@ 以退出",
        doubleCloseHUDFormat: "再次按 %@ 以关闭",
        extraQuitHUDFormat: "使用 %@ 以退出",
        extraCloseHUDFormat: "使用 %@ 以关闭",
        cancelHint: "Esc 取消",
        releaseHint: "松开以确认",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let zhTW = QuitProtectionStrings(
        name: "結束與關閉保護",
        description: "防止誤按 ⌘Q 和 ⌘W",
        intro: "可單獨設定每個快速鍵。僅在完成選定的確認動作後才執行原動作。",
        enabled: "保護此快速鍵",
        enabledCaption: "其他 Command 快速鍵仍可正常使用。",
        mode: "確認模式",
        hold: "按住以確認",
        doublePress: "連按兩次",
        extraModifier: "需要額外變更鍵",
        holdDuration: "按住時間",
        doublePressInterval: "連按間隔",
        modifier: "額外變更鍵",
        appScope: "應用程式",
        allApps: "所有應用程式",
        selectedOnly: "僅所選應用程式",
        allExceptSelected: "除所選外的所有應用程式",
        exceptions: "所選應用程式",
        noExceptions: "未選取任何應用程式",
        addApp: "加入應用程式…",
        feedback: "顯示視覺回饋",
        accessibilityCaption: "該保護功能使用輔助使用僅全域監聽 ⌘Q 和 ⌘W。",
        secureInputHeldFormat: "安全輸入開啟時 %@ 是使用中的 App，可能正在佔用它。在它關閉前，macOS 會對 Vorssaint 隱藏你的按鍵，因此 ⌘Q 和 ⌘W 會不受保護地直接傳給 App。離開其密碼欄位或結束該 App 即可解除。",
        secureInputUnattributed: "不知道是哪個 App 在佔用它。在它關閉前，macOS 會對 Vorssaint 隱藏你的按鍵，因此 ⌘Q 和 ⌘W 會不受保護地直接傳給 App。離開開啟中的密碼欄位，或登出後重新登入即可解除。",
        secureInputUnidentified: "無法辨識佔用它的 App。在它關閉前，macOS 會對 Vorssaint 隱藏你的按鍵，因此 ⌘Q 和 ⌘W 會不受保護地直接傳給 App。由登入視窗遺留的安全輸入，鎖定螢幕後再解鎖通常即可解除。",
        holdQuitHUDFormat: "按住 %@ 以結束",
        holdCloseHUDFormat: "按住 %@ 以關閉",
        doubleQuitHUDFormat: "再次按 %@ 以結束",
        doubleCloseHUDFormat: "再次按 %@ 以關閉",
        extraQuitHUDFormat: "使用 %@ 以結束",
        extraCloseHUDFormat: "使用 %@ 以關閉",
        cancelHint: "Esc 取消",
        releaseHint: "放開以確認",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let zhHK = QuitProtectionStrings(
        name: "結束與關閉保護",
        description: "防止誤按 ⌘Q 和 ⌘W",
        intro: "可單獨設定每個快捷鍵。僅在完成選定的確認動作後才執行原動作。",
        enabled: "保護此快捷鍵",
        enabledCaption: "其他 Command 快捷鍵仍可正常使用。",
        mode: "確認模式",
        hold: "按住以確認",
        doublePress: "連按兩次",
        extraModifier: "需要額外修飾鍵",
        holdDuration: "按住時間",
        doublePressInterval: "連按間隔",
        modifier: "額外修飾鍵",
        appScope: "應用程式",
        allApps: "所有應用程式",
        selectedOnly: "僅所選應用程式",
        allExceptSelected: "除所選外的所有應用程式",
        exceptions: "所選應用程式",
        noExceptions: "未選取任何應用程式",
        addApp: "加入應用程式…",
        feedback: "顯示視覺回饋",
        accessibilityCaption: "該保護功能使用輔助使用僅全域監聽 ⌘Q 和 ⌘W。",
        secureInputHeldFormat: "安全輸入開啟時 %@ 是使用中的 App，可能正在佔用它。在它關閉前，macOS 會對 Vorssaint 隱藏你的按鍵，因此 ⌘Q 和 ⌘W 會不受保護地直接傳給 App。離開其密碼欄位或結束該 App 即可解除。",
        secureInputUnattributed: "不知道是哪個 App 在佔用它。在它關閉前，macOS 會對 Vorssaint 隱藏你的按鍵，因此 ⌘Q 和 ⌘W 會不受保護地直接傳給 App。離開開啟中的密碼欄位，或登出後重新登入即可解除。",
        secureInputUnidentified: "無法辨識佔用它的 App。在它關閉前，macOS 會對 Vorssaint 隱藏你的按鍵，因此 ⌘Q 和 ⌘W 會不受保護地直接傳給 App。由登入視窗遺留的安全輸入，鎖定螢幕後再解鎖通常即可解除。",
        holdQuitHUDFormat: "按住 %@ 以結束",
        holdCloseHUDFormat: "按住 %@ 以關閉",
        doubleQuitHUDFormat: "再次按 %@ 以結束",
        doubleCloseHUDFormat: "再次按 %@ 以關閉",
        extraQuitHUDFormat: "使用 %@ 以結束",
        extraCloseHUDFormat: "使用 %@ 以關閉",
        cancelHint: "Esc 取消",
        releaseHint: "放開以確認",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )

    static let uk = QuitProtectionStrings(
        name: "Захист від виходу та закриття",
        description: "Захищає ⌘Q та ⌘W від випадкових натискань",
        intro: "Налаштуйте кожне клавіатурне скорочення окремо. Початкова дія виконується лише після вибраного підтвердження.",
        enabled: "Захищати це клавіатурне скорочення",
        enabledCaption: "Інші клавіатурні скорочення з Command продовжують працювати як зазвичай.",
        mode: "Режим підтвердження",
        hold: "Утримувати для підтвердження",
        doublePress: "Натиснути двічі",
        extraModifier: "Вимагати додаткову клавішу-модифікатор",
        holdDuration: "Тривалість утримання",
        doublePressInterval: "Інтервал подвійного натискання",
        modifier: "Додаткова клавіша-модифікатор",
        appScope: "Програми",
        allApps: "Усі програми",
        selectedOnly: "Лише вибрані програми",
        allExceptSelected: "Усі, крім вибраних програм",
        exceptions: "Вибрані програми",
        noExceptions: "Не вибрано жодної програми",
        addApp: "Додати програму…",
        feedback: "Показувати візуальний відгук",
        accessibilityCaption: "Для захисту використовується дозвіл «Доступність», щоб глобально відстежувати лише ⌘Q та ⌘W.",
        secureInputHeldFormat: "%@ була активною програмою, коли ввімкнувся захищений ввід, і може утримувати його. Поки він увімкнений, macOS приховує ваші натискання від Vorssaint, тож ⌘Q і ⌘W доходять до програм без захисту. Вихід із поля пароля або завершення програми вимикає його.",
        secureInputUnattributed: "Невідомо, яка програма утримує його. Поки він увімкнений, macOS приховує ваші натискання від Vorssaint, тож ⌘Q і ⌘W доходять до програм без захисту. Вихід із відкритого поля пароля або вихід із системи й повторний вхід вимикають його.",
        secureInputUnidentified: "Не вдалося визначити програму, що утримує його. Поки він увімкнений, macOS приховує ваші натискання від Vorssaint, тож ⌘Q і ⌘W доходять до програм без захисту. Блокування й розблокування екрана часто вимикає ввід, залишений вікном входу.",
        holdQuitHUDFormat: "Утримуйте %@, щоб завершити програму",
        holdCloseHUDFormat: "Утримуйте %@, щоб закрити вікно",
        doubleQuitHUDFormat: "Натисніть %@ ще раз, щоб завершити програму",
        doubleCloseHUDFormat: "Натисніть %@ ще раз, щоб закрити вікно",
        extraQuitHUDFormat: "Використайте %@, щоб завершити програму",
        extraCloseHUDFormat: "Використайте %@, щоб закрити вікно",
        cancelHint: "Esc скасовує",
        releaseHint: "Відпустіть для підтвердження",
        shiftKey: "Shift",
        optionKey: "Option",
        controlKey: "Control"
    )
}
