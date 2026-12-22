import SwiftUI
import SwiftData

struct LinksView: View {
    
    @Query(sort: \Post.date) var posts: [Post]

    @Environment(MetaData.self) var metaData: MetaData
    @Environment(Router.self) var router: Router
    @Environment(SiteStatistics.self) var statistics: SiteStatistics
    
    var body: some View {
        List {
            ForEach(metaData.tags.tagItems) { tagItem in
                if tagItem.numberOfLinks > 0 {
                    Button {
                        router.currentNavigationPath.append(NavigationTarget.link(tagItem))
                    } label: {
                        HStack {
                            Text(tagItem.key)
                            Spacer()
                            Text("\(tagItem.numberOfLinks)")
                                .foregroundStyle(.secondary)
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.tertiary)
                        }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .task {
            if metaData.tags.tagItems.isEmpty {
                await metaData.tags.createTags(posts)
            }
            if statistics.data.numberOfPosts == 0 {
                await statistics.createStatistics(posts, index: metaData.index, tags: metaData.tags, serials: metaData.serials)
            }
            for tagItem in metaData.tags.tagItems {
                if tagItem.numberOfLinks == 0 {
                    await tagItem.addLinks(posts)
                }
            }
        }
        .navigationTitle("Links")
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
