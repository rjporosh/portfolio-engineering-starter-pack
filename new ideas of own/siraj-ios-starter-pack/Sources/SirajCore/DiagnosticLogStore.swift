import Foundation

public actor DiagnosticLogStore {
    public struct Entry: Sendable {
        public let date: Date
        public let level: String
        public let category: String
        public let safeMessage: String
    }

    private let capacity: Int
    private var entries: [Entry] = []

    public init(capacity: Int = 500) { self.capacity = max(1, capacity) }

    public func append(level: String, category: String, safeMessage: String) {
        entries.append(Entry(date: .now, level: level, category: category, safeMessage: safeMessage))
        if entries.count > capacity { entries.removeFirst(entries.count - capacity) }
    }

    public func snapshot() -> [Entry] { entries }
}
