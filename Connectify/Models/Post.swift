import Foundation

struct Post: Identifiable, Equatable {
    let id: String
    let user: User
    let content: String
    let imageURL: URL?
    let timestamp: Date
    let type: PostType
    
    // Auto-synthesized Equatable conformance is sufficient
    static func ==(lhs: Post, rhs: Post) -> Bool {
        lhs.id == rhs.id &&
        lhs.user == rhs.user &&
        lhs.content == rhs.content &&
        lhs.imageURL == rhs.imageURL &&
        lhs.timestamp == rhs.timestamp &&
        lhs.type == rhs.type
    }
}

enum PostType: Equatable {
    case text
    case image
    case videoPreview
}
