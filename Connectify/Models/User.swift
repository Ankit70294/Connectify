import Foundation

struct User: Identifiable, Equatable {
    let id: String
    let username: String
    let avatarURL: URL?
    let bio: String
    let followersCount: Int
    let followingCount: Int
    
    // Auto-synthesized Equatable conformance is sufficient
    static func ==(lhs: User, rhs: User) -> Bool {
        lhs.id == rhs.id &&
        lhs.username == rhs.username &&
        lhs.avatarURL == rhs.avatarURL &&
        lhs.bio == rhs.bio &&
        lhs.followersCount == rhs.followersCount &&
        lhs.followingCount == rhs.followingCount
    }
}
