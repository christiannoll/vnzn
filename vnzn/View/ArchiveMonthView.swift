import SwiftUI

struct ArchiveMonthView: View {
    
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    let archiveMonth: ArchiveMonth

    var body: some View {
        List {
            ForEach (archiveMonth.posts) { post in
                PostRow(post: post, posts: archiveMonth.posts, action: {})
            }
        }
        .modifier(IgnoreInnerInset(edge: .trailing))
        .contentMargins(.top, verticalSizeClass == .compact ? 0 : nil, for: .scrollContent)
        .scrollContentBackground(.hidden)
        .navigationTitle(archiveMonth.monthName)
    }
}
