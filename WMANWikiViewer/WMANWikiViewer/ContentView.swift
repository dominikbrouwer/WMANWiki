import SwiftUI

struct ContentView: View {
    @State private var sections: [WikiSection] = []
    @State private var selection: WikiSection.ID?
    @State private var loadError: String?
    @State private var search = ""

    private var filtered: [WikiSection] {
        let q = search.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return sections }
        return sections.filter { $0.title.localizedCaseInsensitiveContains(q) }
    }

    var body: some View {
        NavigationSplitView {
            Group {
                if let loadError {
                    ContentUnavailableView(
                        "Konnte Dokument nicht laden",
                        systemImage: "exclamationmark.triangle",
                        description: Text(loadError)
                    )
                } else if sections.isEmpty {
                    ProgressView("Lade WMAN…")
                        .controlSize(.large)
                } else {
                    List(filtered, selection: $selection) { section in
                        OutlineRow(section: section)
                            .tag(section.id)
                    }
                    .listStyle(.sidebar)
                    .navigationSplitViewColumnWidth(min: 220, ideal: 300, max: 400)
                    .searchable(text: $search, placement: .sidebar, prompt: "Abschnitte")
                }
            }
            .navigationTitle("WMAN Wiki")
        } detail: {
            if let id = selection, let section = sections.first(where: { $0.id == id }) {
                MarkdownReadingView(title: section.title, markdown: section.markdown)
            } else {
                ContentUnavailableView(
                    "Abschnitt wählen",
                    systemImage: "doc.text",
                    description: Text("Links in der Seitenleiste einen Eintrag auswählen.")
                )
            }
        }
        .navigationSplitViewStyle(.balanced)
        .task { await loadDocument() }
    }

    @MainActor
    private func loadDocument() async {
        guard let url = Bundle.main.url(forResource: "wman_master", withExtension: "md") else {
            loadError = "Datei wman_master.md fehlt im App-Bundle (Build Phase „Copy Bundle Resources“ prüfen)."
            return
        }
        do {
            let text = try String(contentsOf: url, encoding: .utf8)
            sections = WikiParser.sections(from: text)
            selection = sections.first?.id
            loadError = nil
        } catch {
            loadError = error.localizedDescription
        }
    }
}

private struct OutlineRow: View {
    let section: WikiSection

    var body: some View {
        Text(section.title)
            .font(levelFont)
            .padding(.leading, CGFloat(max(0, section.level - 1)) * 10)
    }

    private var levelFont: Font {
        switch section.level {
        case 0: return .subheadline.weight(.medium)
        case 1: return .headline
        case 2: return .body.weight(.semibold)
        default: return .body
        }
    }
}

/// Darstellung per AttributedString (System-Markdown); LaTeX-Blöcke werden als Text mit $ angezeigt.
private struct MarkdownReadingView: View {
    let title: String
    let markdown: String

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(title)
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.primary)

                if let attributed = try? AttributedString(markdown: markdown) {
                    Text(attributed)
                        .font(.body)
                        .foregroundStyle(.primary)
                        .textSelection(.enabled)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    Text(markdown)
                        .font(.system(.body, design: .monospaced))
                        .textSelection(.enabled)
                }
            }
            .padding(24)
            .frame(maxWidth: 720, alignment: .leading)
            .frame(maxWidth: .infinity)
        }
        .background(Color(nsColor: .textBackgroundColor))
    }
}

#Preview {
    ContentView()
}
