import SwiftUI
import SwiftData

struct TagsView: View {

    @Query(sort: \Post.date) var posts: [Post]

    @Environment(MetaData.self) var metaData: MetaData
    @Environment(Router.self) var router: Router
    
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    var body: some View {
        List {
            ForEach(metaData.tags.tagItems) { tagItem in
                Button {
                    router.currentNavigationPath.append(NavigationTarget.tag(tagItem))
                } label: {
                    HStack {
                        Text(tagItem.key)
                        Spacer()
                        Text(tagItem.numberOfPosts)
                            .foregroundStyle(.secondary)
                        Image(systemName: "chevron.right")
                            .foregroundStyle(.tertiary)
                    }
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .modifier(IgnoreInnerInset(edge: .trailing))
        .contentMargins(.top, verticalSizeClass == .compact ? 0 : nil, for: .scrollContent)
        .task {
            if metaData.tags.tagItems.isEmpty {
                await metaData.tags.createTags(posts)
            }
        }
        .navigationTitle("Kategorien")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("sort", systemImage: "chevron.up.chevron.down") {
                    sort()
                }
            }
        }
    }

    private func sort() {
        metaData.tags.sortByNextOrder()
    }
}
