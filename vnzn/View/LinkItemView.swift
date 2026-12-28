import SwiftUI
import SafariServices

struct LinkItem: Identifiable {
    let id = UUID()
    let title: String
    let url: URL
    let icon: String
}

struct LinkSection: Identifiable {
    let letter: String
    let items: [LinkItem]
    var id: String { letter }
}

struct LinkItemView: View {
    
    private let tagItem: TagItem
    private let sections: [LinkSection]
    
    @State private var isAscending = true
    
    @Environment(Router.self) var router: Router
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    
    private let columns = [
        GridItem(.adaptive(minimum: 220))
    ]
    
    private var sortedSections: [LinkSection] {
        isAscending ? sections : Array(sections.reversed())
    }
    
    init(tagItem: TagItem) {
        self.tagItem = tagItem
        self.sections = Self.makeSections(from: tagItem)
    }
    
    var body: some View {
        Group {
            if verticalSizeClass == .compact {
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 30) {
                        ForEach(sortedSections) { section in
                            Section(section.letter) {
                                ForEach(section.items) { item in
                                    row(for: item)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
            } else {
                List {
                    ForEach(sections) { section in
                        Section(section.letter) {
                            ForEach(section.items) { item in
                                row(for: item)
                            }
                        }
                    }
                }
            }
        }
        .modifier(IgnoreInnerInset(edge: .trailing))
        .navigationTitle(tagItem.key)
        .environment(\.openURL, OpenURLAction { url in
            guard ["http", "https"].contains(url.scheme?.lowercased() ?? "") else {
                return .systemAction
            }
            router.currentNavigationPath.append(NavigationTarget.web(url))
            return .handled
        })
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("sort", systemImage: "chevron.up.chevron.down") {
                    isAscending.toggle()
                }
            }
        }
    }
    
    private func row(for item: LinkItem) -> some View {
        Link(destination: item.url) {
            HStack {
                Label {
                    VStack(alignment: .leading) {
                        Text(item.title)
                            .foregroundStyle(.primary)
                        Text(item.url.host() ?? "")
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }
                } icon: {
                    Image(systemName: item.icon)
                        .foregroundStyle(.gray)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(.tertiary)
            }
        }
    }
    
    private static func makeSections(from tagItem: TagItem) -> [LinkSection] {
        var items = [LinkItem]()
        for link in tagItem.links {
            guard let url = URL(string: link.key) else { continue }
            let title = link.value
                .trimmingCharacters(in: CharacterSet(charactersIn: "\""))
                .capitalizingFirstLetter()
            items.append(LinkItem(title: title, url: url, icon: "globe"))
        }
        items.sort { $0.title.localizedStandardCompare($1.title) == .orderedAscending }
        
        let grouped = Dictionary(grouping: items) { item -> String in
            // Ä -> A, Ö -> O usw.
            let first = String(item.title.prefix(1))
                .folding(options: .diacriticInsensitive,
                         locale: Locale(identifier: "de_DE"))
                .uppercased()
            // Ziffern und Sonderzeichen sammeln
            return first.first?.isLetter == true ? first : "#"
        }
        
        return grouped
            .map { LinkSection(letter: $0.key, items: $0.value) }
            .sorted { $0.letter.localizedStandardCompare($1.letter) == .orderedAscending }
    }
}
