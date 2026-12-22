import SwiftUI

struct LinkItem: Identifiable {
    let id = UUID()
    let title: String
    let url: URL
    let icon: String
}

struct LinkItemView: View {
    
    private let tagItem: TagItem
    private var linkItems = [LinkItem]()
    
    init(tagItem: TagItem) {
        self.tagItem = tagItem
        initLinkItems()
    }
    
    var body: some View {
        List(linkItems) { item in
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
                    Image(systemName: "arrow.up.right")
                        .foregroundStyle(.tertiary)
                }
            }
        }
        .navigationTitle(tagItem.key)
    }
    
    mutating private func initLinkItems() {
        for link in tagItem.links {
            var title = link.value.capitalizingFirstLetter()
            title = title.trimmingCharacters(in: CharacterSet(charactersIn: "\""))
            let linkItem = LinkItem(title: title,
                                    url: URL(string: link.key)!,
                                    icon: "globe")
            linkItems.append(linkItem)
        }
        linkItems.sort { $0.title < $1.title }
    }
}
