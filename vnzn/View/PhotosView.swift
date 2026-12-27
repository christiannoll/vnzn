import SwiftUI

struct PhotosView: View {
    
    @State private var posts: [Post] = []

    @Environment(MetaData.self) var metaData: MetaData
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    let columns = [
        GridItem(.adaptive(minimum: 220))
    ]

    var body: some View {
        Group {
            if verticalSizeClass == .compact {
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 10) {
                        ForEach (posts) { post in
                            PostRow(post: post, posts: posts, action: {})
                        }
                    }
                }
            } else {
                List {
                    ForEach (posts) { post in
                        PostRow(post: post, posts: posts, action: {})
                    }
                }
            }
        }
        .contentMargins(.top, verticalSizeClass == .compact ? 0 : nil, for: .scrollContent)
        .onAppear {
            if let tagItem = metaData.tags.getTagItem(tagItemKey) {
                posts = tagItem.posts
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("sort", systemImage: "chevron.up.chevron.down") {
                    posts.reverse()
                }
            }
        }
        .modifier(IgnoreInnerInset(edge: .trailing))
        .contentMargins(.top, verticalSizeClass == .compact ? 0 : nil, for: .scrollContent)
        .navigationTitle("Fotos")
        .scrollContentBackground(.hidden)
    }
    
    private var tagItemKey: String {
        VnznEnv.isCurrentLanguageEnglish ? "Photo" : "Foto"
    }
}

