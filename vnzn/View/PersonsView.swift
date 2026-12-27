import SwiftUI
import SwiftData

struct PersonsView: View {

    @Query(sort: \Post.date) var posts: [Post]
    @Environment(Router.self) var router: Router
    @Environment(MetaData.self) var metaData: MetaData
    
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    @State private var sortOrderReversed: Bool = false

    var body: some View {
        List {
            ForEach(metaData.persons.register.registerItems, id: \.self) { item in
                Text(item.content)
                    .bold()
                ForEach(item.posts, id: \.self) { post in
                    Button {
                        router.currentNavigationPath.append(NavigationTarget.post(post, posts))
                    } label: {
                        HStack {
                            Text(post.title)
                                .foregroundStyle(.secondary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(.tertiary)
                        }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("sort", systemImage: "chevron.up.chevron.down") {
                    sort()
                }
            }
        }
        .task {
            if metaData.persons.register.registerItems.isEmpty {
                await metaData.persons.createPersonsRegister(posts)
            }
        }
        .modifier(IgnoreInnerInset(edge: .trailing))
        .contentMargins(.top, verticalSizeClass == .compact ? 0 : nil, for: .scrollContent)
        .navigationTitle("Personen")
    }

    private func sort() {
        sortOrderReversed.toggle()
        if sortOrderReversed {
            metaData.persons.register.registerItems.sort(by: >)
        } else {
            metaData.persons.register.registerItems.sort()
        }
    }
}
