import SwiftUI

struct TagItemView: View {
    
    let tagItem: TagItem
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    let columns = [
        GridItem(.adaptive(minimum: 220))
    ]

    var body: some View {
        Group {
            if verticalSizeClass == .compact && tagItem.isImageTag() {
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 10) {
                        ForEach (tagItem.posts) { post in
                            PostRow(post: post, posts: tagItem.posts, action: {})
                        }
                    }
                }
            } else {
                List {
                    ForEach (tagItem.posts) { post in
                        PostRow(post: post, posts: tagItem.posts, action: {})
                    }
                }
            }
        }
        .modifier(IgnoreInnerInset(edge: .trailing))
        .navigationTitle(tagItem.key)
        .scrollContentBackground(.hidden)
    }
}
