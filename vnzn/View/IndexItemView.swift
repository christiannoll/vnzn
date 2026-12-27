import SwiftUI

struct IndexItemView: View {
    
    let indexItem: IndexItem

    var body: some View {
        List {
            ForEach (indexItem.posts) { post in
                PostRow(post: post, posts: indexItem.posts, action: {})
            }
        }
        .modifier(IgnoreInnerInset(edge: .trailing))
        .navigationTitle(indexItem.key)
        .scrollContentBackground(.hidden)
    }
}
