import SwiftUI

struct NavigationDestination: ViewModifier {

    func body(content: Content) -> some View {
        content
            .navigationDestination(for: NavigationTarget.self) { navTarget in
                switch navTarget {
                case .tag(let tagItem):
                    TagItemView(tagItem: tagItem)
                case .serials:
                    SerialsView()
                case .links:
                    LinksView()
                case .link(let tagItem):
                    LinkItemView(tagItem: tagItem)
                case .archive:
                    ArchiveView()
                case .archiveMonth(let archiveMonth):
                    ArchiveMonthView(archiveMonth: archiveMonth)
                case .statistics:
                    StatisticsView()
                case .timeline:
                    TimelineView()
                case .post(let post, let posts):
                    PostView(post: post, posts: posts)
                case .index:
                    IndexView()
                case .indexItem(let indexItem):
                    IndexItemView(indexItem: indexItem)
                case .persons:
                    PersonsView()
                case .movies:
                    MoviesView()
                case .books:
                    BooksView()
                case .photos:
                    PhotosView()
                case .shortStories:
                    ShortStoriesView()
                case .ai:
                    AiView()
                case .experiments:
                    ExperimentsView()
                case .randomPost:
                    RandomPostView()
                case .personsCloud:
                    PersonsCloudView()
                case .person(let registerItem):
                    RegisterItemView(item: registerItem)
                case .topicsCloud:
                    TopicsCloudView()
                case .topic(let registerItem):
                    RegisterItemView(item: registerItem)
                case .tags:
                    TagsView()
                case .appInfo:
                    AppInfoView()
                case .widgetPost(let postId):
                    PostWidgetView(id: postId)
                case .past:
                    PastView()
                case .privacy:
                    PrivacyView()
                case .termsOfUse:
                    TermsOfUseView()
                case .searchIntent(let searchTerm):
                    SearchIntentView(searchText: searchTerm)
                case .imprint:
                    ImprintView()
                case .copyright:
                    CopyrightView()
                case .similarPosts(let post):
                    SimilarPostsView(post: post)
                case .web(let url):
                    SafariWebView(url: url)
                case .portal:
                    PortalView()
                }
            }
    }
}

extension View {
    func selectNavigationDestination() -> some View {
        modifier(NavigationDestination())
    }
}
