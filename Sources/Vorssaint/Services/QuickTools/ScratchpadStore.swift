// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

/// A failed read must never authorize a later autosave or migration cleanup.
struct ScratchpadStore {
    let directoryURL: URL?
    let defaults: UserDefaults
    /// A folder the person chose: each text file in it is one memo, and the
    /// app's own document is left alone while it is set.
    let folderURL: URL?
    private(set) var lastSavedDocument: ScratchpadDocument?
    private var canSave = false
    /// Which file each memo read from or written to the folder lives in.
    private var fileNames: [UUID: String] = [:]
    private var fallbackName = "Memo"

    init(directoryURL: URL?, defaults: UserDefaults, folderURL: URL? = nil) {
        self.directoryURL = directoryURL
        self.defaults = defaults
        self.folderURL = folderURL
    }

    /// The file a memo lives in, once it has been written.
    func fileURL(for id: UUID) -> URL? {
        guard let folderURL, let name = fileNames[id] else { return nil }
        return folderURL.appendingPathComponent(name)
    }

    mutating func load(defaultName: String,
                       retention: ScratchpadRetention,
                       now: Date) throws -> ScratchpadDocument {
        canSave = false
        lastSavedDocument = nil
        if let folderURL { return try loadFolder(folderURL, defaultName: defaultName) }
        guard let directoryURL else { throw CocoaError(.fileReadUnknown) }
        let url = directoryURL.appendingPathComponent("Scratchpad.json")
        let legacyURL = directoryURL.appendingPathComponent("Scratchpad.txt")
        let storedData = try Self.readIfPresent(at: url)
        let preference = defaults.object(forKey: DefaultsKey.scratchpadDocument)
        let decoded: ScratchpadDocument
        var migratedLegacyFile = false

        if let storedData {
            decoded = try JSONDecoder().decode(ScratchpadDocument.self, from: storedData)
            lastSavedDocument = decoded
        } else if let preference {
            guard let data = preference as? Data else { throw CocoaError(.fileReadCorruptFile) }
            decoded = try JSONDecoder().decode(ScratchpadDocument.self, from: data)
        } else if let data = try Self.readIfPresent(at: legacyURL) {
            guard let text = String(data: data, encoding: .utf8) else {
                throw CocoaError(.fileReadInapplicableStringEncoding)
            }
            let attributes = try FileManager.default.attributesOfItem(atPath: legacyURL.path)
            decoded = .initial(defaultName: defaultName, text: text,
                               modifiedAt: attributes[.modificationDate] as? Date)
            migratedLegacyFile = true
        } else {
            decoded = .initial(defaultName: defaultName)
        }

        var loaded = decoded.sanitized(defaultName: defaultName)
        loaded.applyRetention(retention, now: now)
        canSave = true
        if save(loaded) {
            if preference != nil { defaults.removeObject(forKey: DefaultsKey.scratchpadDocument) }
            if migratedLegacyFile { try? FileManager.default.removeItem(at: legacyURL) }
        }
        return loaded
    }

    @discardableResult
    mutating func save(_ document: ScratchpadDocument) -> Bool {
        guard canSave else { return false }
        if document == lastSavedDocument { return true }
        if let folderURL { return saveFolder(document, in: folderURL) }
        guard let directoryURL, let data = document.encoded() else { return false }
        let url = directoryURL.appendingPathComponent("Scratchpad.json")
        guard PrivateFileStore.createDirectory(at: directoryURL),
              PrivateFileStore.write(data, to: url),
              (try? Data(contentsOf: url)) == data else { return false }
        lastSavedDocument = document
        return true
    }

    // MARK: - A memo folder

    /// Reads every text file in the folder, newest first. Retention never
    /// applies here: these are the person's own files, not a scratch area.
    private mutating func loadFolder(_ folder: URL, defaultName: String) throws -> ScratchpadDocument {
        fallbackName = defaultName
        let names = try FileManager.default.contentsOfDirectory(atPath: folder.path)
            .filter(ScratchpadFolderSupport.isMemoFile)
        var read: [(pad: ScratchpadPad, file: String)] = []
        for name in names {
            let url = folder.appendingPathComponent(name)
            // A file that is not UTF-8 text is left out rather than shown
            // garbled and then written back that way.
            guard let data = try? Data(contentsOf: url),
                  let text = String(data: data, encoding: .utf8) else { continue }
            let modified = (try? url.resourceValues(forKeys: [.contentModificationDateKey]))?
                .contentModificationDate
            let pad = ScratchpadPad(id: ScratchpadFolderSupport.padID(forFileName: name),
                                    name: ScratchpadFolderSupport.padName(forFileName: name),
                                    text: text,
                                    modifiedAt: modified)
            read.append((pad, name))
        }
        read.sort {
            let left = $0.pad.modifiedAt ?? .distantPast, right = $1.pad.modifiedAt ?? .distantPast
            return left != right ? left > right : $0.file.localizedStandardCompare($1.file) == .orderedAscending
        }
        fileNames = Dictionary(read.map { ($0.pad.id, $0.file) }, uniquingKeysWith: { first, _ in first })
        var document: ScratchpadDocument
        if read.isEmpty {
            document = .initial(defaultName: defaultName)
        } else {
            let selectedName = defaults.string(forKey: DefaultsKey.scratchpadFolderSelection)
            let selected = read.first { $0.file == selectedName }?.pad.id ?? read[0].pad.id
            document = ScratchpadDocument(pads: read.map(\.pad), selectedID: selected)
        }
        document = document.sanitized(defaultName: defaultName)
        lastSavedDocument = document
        canSave = true
        return document
    }

    /// Carries out on disk what changed since the last save. A removed memo
    /// goes to the Trash, never straight off the disk.
    private mutating func saveFolder(_ document: ScratchpadDocument, in folder: URL) -> Bool {
        let plan = ScratchpadFolderSupport.changes(from: lastSavedDocument, to: document,
                                                   fileNames: fileNames, fallbackName: fallbackName)
        let manager = FileManager.default
        // The map follows each step that lands, so a save that stops halfway
        // is retried from what is really on disk, not from the plan.
        for change in plan.changes {
            do {
                switch change {
                case .trash(let name):
                    let url = folder.appendingPathComponent(name)
                    if manager.fileExists(atPath: url.path) { try manager.trashItem(at: url, resultingItemURL: nil) }
                    if let id = fileNames.first(where: { $0.value == name })?.key { fileNames[id] = nil }
                case .rename(let from, let to):
                    try manager.moveItem(at: folder.appendingPathComponent(from),
                                         to: folder.appendingPathComponent(to))
                    if let id = fileNames.first(where: { $0.value == from })?.key { fileNames[id] = to }
                case .create(let name, let text):
                    try Data(text.utf8).write(to: folder.appendingPathComponent(name), options: .atomic)
                    if let id = plan.fileNames.first(where: { $0.value == name })?.key { fileNames[id] = name }
                case .write(let name, let text):
                    try Data(text.utf8).write(to: folder.appendingPathComponent(name), options: .atomic)
                }
            } catch {
                return false
            }
        }
        fileNames = plan.fileNames
        if let selected = fileNames[document.selectedID] {
            defaults.set(selected, forKey: DefaultsKey.scratchpadFolderSelection)
        }
        lastSavedDocument = document
        return true
    }

    private static func readIfPresent(at url: URL) throws -> Data? {
        do {
            return try Data(contentsOf: url)
        } catch let error as CocoaError where error.code == .fileReadNoSuchFile {
            return nil
        }
    }
}
