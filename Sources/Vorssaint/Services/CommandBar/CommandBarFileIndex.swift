// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import CoreServices
import Foundation

/// Every name under the chosen folders, read once when the bar opens and
/// searched in memory after that.
///
/// Asking Spotlight per keystroke for `*word*` found only names holding the
/// typed letters in that exact run: no typo was forgiven and Korean initials
/// found nothing. Folders a person names are usually small, so here they are
/// listed once and every keystroke is a comparison through the bar's own
/// scoring instead.
///
/// The listing still goes through Spotlight, which needs no permission. Only
/// a folder Spotlight knows nothing about is walked on disk, and folders past
/// `CommandBarFileSearchSupport.indexLimit` are left to the per-query search.
final class CommandBarFileIndex {
    /// Called on the main thread once a listing lands.
    var onReady: (() -> Void)?

    /// The names read, or empty while none have been.
    private(set) var items: [CommandBarFileSearchSupport.IndexedName] = []
    /// The folders were listed in full and fit the limit. When false a search
    /// falls back to asking Spotlight per query.
    private(set) var isComplete = false
    private(set) var isLoading = false

    /// A listing this young is reused by the next opening.
    static let freshness: TimeInterval = 30

    private var builtAt: Date?
    private var signature: String?
    private var generation = 0
    private let queue = DispatchQueue(label: "com.vorssaint.commandbar.file-index", qos: .userInitiated)

    /// Forgets everything, for folders or ignores that changed.
    func reset() {
        generation &+= 1
        items = []
        isComplete = false
        isLoading = false
        builtAt = nil
        signature = nil
    }

    /// Lists the folders again unless a recent listing of the same folders is
    /// still good.
    func refresh(scopes: [String], patterns: [String]) {
        let key = scopes.joined(separator: "\n") + "\0" + patterns.joined(separator: "\n")
        if key == signature, isLoading { return }
        if key == signature, let builtAt, Date().timeIntervalSince(builtAt) < Self.freshness { return }
        guard !scopes.isEmpty else {
            reset()
            return
        }
        generation &+= 1
        let runGeneration = generation
        signature = key
        isLoading = true
        queue.async { [weak self] in
            let listing = Self.list(scopes: scopes, patterns: patterns)
            DispatchQueue.main.async {
                guard let self, self.generation == runGeneration else { return }
                self.items = listing.items
                self.isComplete = listing.complete
                self.isLoading = false
                self.builtAt = Date()
                self.onReady?()
            }
        }
    }

    // MARK: - Listing

    private static func list(scopes: [String],
                             patterns: [String]) -> (items: [CommandBarFileSearchSupport.IndexedName], complete: Bool) {
        let limit = CommandBarFileSearchSupport.indexLimit
        var seen = Set<String>()
        var items: [CommandBarFileSearchSupport.IndexedName] = []
        var packageCache: [String: Bool] = [:]
        func isPackage(_ path: String) -> Bool {
            if let cached = packageCache[path] { return cached }
            let value = (try? URL(fileURLWithPath: path).resourceValues(forKeys: [.isPackageKey]).isPackage) == true
            packageCache[path] = value
            return value
        }
        for scope in scopes {
            var found = spotlightListing(of: scope, limit: limit + 1)
            if found.isEmpty { found = diskListing(of: scope, limit: limit + 1) }
            // Spotlight stops at the cap before anything is filtered, so a
            // cut listing is told by its raw size, not by what survives.
            if found.count > limit { return ([], false) }
            for (path, modified) in found where path != scope {
                guard CommandBarFileSearchSupport.isOfferable(path: path, isPackage: isPackage),
                      !CommandBarFileSearchSupport.isIgnored(path: path, patterns: patterns),
                      seen.insert(path).inserted else { continue }
                items.append(.init(path: path, modified: modified))
                if items.count > limit { return ([], false) }
            }
        }
        return (items, true)
    }

    /// Every name Spotlight holds under one folder.
    private static func spotlightListing(of scope: String, limit: Int) -> [(String, Double)] {
        guard let query = MDQueryCreate(kCFAllocatorDefault, "kMDItemFSName == \"*\"" as CFString, nil, nil)
        else { return [] }
        MDQuerySetMaxCount(query, CFIndex(limit))
        MDQuerySetSearchScope(query, [scope] as CFArray, 0)
        guard MDQueryExecute(query, CFOptionFlags(kMDQuerySynchronous.rawValue)) else { return [] }
        let count = MDQueryGetResultCount(query)
        var result: [(String, Double)] = []
        result.reserveCapacity(count)
        for index in 0..<count {
            guard let raw = MDQueryGetResultAtIndex(query, index) else { continue }
            let item = unsafeBitCast(raw, to: MDItem.self)
            guard let path = MDItemCopyAttribute(item, kMDItemPath) as? String else { continue }
            let date = MDItemCopyAttribute(item, kMDItemFSContentChangeDate) as? Date
            result.append((path, date?.timeIntervalSince1970 ?? 0))
        }
        return result
    }

    /// The same, read from the disk, for a folder Spotlight does not index:
    /// a volume with indexing off, or a folder excluded in Spotlight's
    /// privacy list. Hidden names and the inside of packages are skipped the
    /// way Finder skips them.
    private static func diskListing(of scope: String, limit: Int) -> [(String, Double)] {
        let keys: [URLResourceKey] = [.contentModificationDateKey]
        guard let enumerator = FileManager.default.enumerator(
            at: URL(fileURLWithPath: scope, isDirectory: true),
            includingPropertiesForKeys: keys,
            options: [.skipsHiddenFiles, .skipsPackageDescendants],
            errorHandler: { _, _ in true })
        else { return [] }
        var result: [(String, Double)] = []
        for case let url as URL in enumerator {
            let date = (try? url.resourceValues(forKeys: Set(keys)))?.contentModificationDate
            result.append((url.path, date?.timeIntervalSince1970 ?? 0))
            if result.count >= limit { break }
        }
        return result
    }
}
