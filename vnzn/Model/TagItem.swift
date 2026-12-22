import Foundation

@Observable
class TagItem: Identifiable, Hashable {
    
    private let _key: String
    private let folderName: String
    var posts: [Post] = []
    
    private var _links: [String: String] = [:]

    var id: String { _key }

    var key: String { _key }
    
    init(_ key: String, _ folderName: String) {
        self._key = key
        self.folderName = folderName
    }
    
    var links: [String: String] {
        _links
    }

    var numberOfPosts: String {
        "\(posts.count)"
    }
    
    var numberOfLinks: Int {
        _links.count
    }

    var tagTitle: String {
        key + " (" + String(posts.count) + ")"
    }

    func isImageTag() -> Bool {
        for post in posts {
            if post.type == .text {
                return false
            }
        }
        return true
    }

    func addPost(_ post: Post) {
        posts.append(post)
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(key)
    }
    
    func addLinks(_ postsWithLinks: [Post]) async {
        let ownPosts = Set(posts)
        let wikipediaLinks = postsWithLinks
            .filter { ownPosts.contains($0) }
            .flatMap { $0.links }
            .filter { $0.key.contains("wikipedia.org") }
            .map { ($0.key, $0.value) }

        _links.merge(wikipediaLinks) { _, new in new }
    }
}

extension TagItem: Equatable {}

func ==(lhs: TagItem, rhs: TagItem) -> Bool {
    lhs.key == rhs.key
}
