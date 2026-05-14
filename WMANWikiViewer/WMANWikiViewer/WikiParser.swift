import Foundation

struct WikiSection: Identifiable, Hashable {
    let id: UUID
    let level: Int
    let title: String
    /// Markdown inkl. Überschriftenzeile bis vor die nächste Sektion gleicher oder höherer Ebene.
    let markdown: String

    init(level: Int, title: String, markdown: String) {
        self.id = UUID()
        self.level = level
        self.title = title
        self.markdown = markdown
    }
}

enum WikiParser {
    private static let headingRegex: NSRegularExpression = {
        let pattern = "^(#{1,6})\\s+(.+)$"
        return try! NSRegularExpression(pattern: pattern, options: [.anchorsMatchLines])
    }()

    /// Zerlegt das Master-Markdown anhand von ATX-Überschriften in Sektionen (für Sidebar + Lesen).
    static func sections(from text: String) -> [WikiSection] {
        let ns = text as NSString
        let matches = headingRegex.matches(in: text, range: NSRange(location: 0, length: ns.length))
        guard !matches.isEmpty else {
            return [WikiSection(level: 1, title: "Dokument", markdown: text)]
        }

        var result: [WikiSection] = []
        if let first = matches.first, first.range.location > 0 {
            let pre = ns.substring(with: NSRange(location: 0, length: first.range.location))
            let trimmed = pre.trimmingCharacters(in: .whitespacesAndNewlines)
            if !trimmed.isEmpty {
                result.append(WikiSection(level: 0, title: "Vorspann", markdown: pre))
            }
        }
        for (index, match) in matches.enumerated() {
            guard match.numberOfRanges >= 3 else { continue }
            let hashes = ns.substring(with: match.range(at: 1))
            let title = ns.substring(with: match.range(at: 2)).trimmingCharacters(in: .whitespaces)
            let level = hashes.count
            let start = match.range.location
            let end: Int
            if index + 1 < matches.count {
                end = matches[index + 1].range.location
            } else {
                end = ns.length
            }
            let chunk = ns.substring(with: NSRange(location: start, length: end - start))
            result.append(WikiSection(level: level, title: title, markdown: chunk))
        }
        return result
    }
}
