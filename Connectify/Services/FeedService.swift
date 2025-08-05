import Combine
import Foundation

protocol FeedServiceProtocol {
    func fetchPosts(page: Int) -> AnyPublisher<[Post], Error>
    func fetchUserProfile() -> AnyPublisher<User, Error>
    func fetchNotifications(page: Int) -> AnyPublisher<[Notification], Error>
}

class FeedService: FeedServiceProtocol {
    private let cache = NSCache<NSString, NSArray>()
    
    func fetchPosts(page: Int) -> AnyPublisher<[Post], Error> {
        Future { promise in
            if let cachedPosts = self.cache.object(forKey: "posts_page_\(page)" as NSString) as? [Post] {
                promise(.success(cachedPosts))
                return
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                let posts = (1...20).map { index in
                    Post(
                        id: UUID().uuidString,
                        user: User(
                            id: UUID().uuidString,
                            username: "user\(index)",
                            avatarURL: URL(string: "https://example.com/avatar\(index).jpg"),
                            bio: "Bio for user \(index)",
                            followersCount: Int.random(in: 100...1000),
                            followingCount: Int.random(in: 100...500)
                        ),
                        content: "Sample post \(index) for page \(page). This is a longer description to demonstrate scrolling content in the feed.",
                        imageURL: index % 2 == 0 ? URL(string: "https://example.com/image\(index).jpg") : nil,
                        timestamp: Date().addingTimeInterval(-Double(index * 3600)),
                        type: index % 3 == 0 ? .image : index % 3 == 1 ? .videoPreview : .text
                    )
                }
                self.cache.setObject(posts as NSArray, forKey: "posts_page_\(page)" as NSString)
                promise(.success(posts))
            }
        }
        .eraseToAnyPublisher()
    }
    
    func fetchUserProfile() -> AnyPublisher<User, Error> {
        Future { promise in
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                let user = User(
                    id: UUID().uuidString,
                    username: "current_user",
                    avatarURL: URL(string: "https://example.com/current_user.jpg"),
                    bio: "Welcome to my profile! I'm passionate about technology and sharing my thoughts with the world. This is a longer bio to test scrolling and layout behavior.",
                    followersCount: 1500,
                    followingCount: 300
                )
                promise(.success(user))
            }
        }
        .eraseToAnyPublisher()
    }
    
    func fetchNotifications(page: Int) -> AnyPublisher<[Notification], Error> {
        Future { promise in
            if let cachedNotifications = self.cache.object(forKey: "notifications_page_\(page)" as NSString) as? [Notification] {
                promise(.success(cachedNotifications))
                return
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                let notifications = (1...20).map { index in
                    Notification(
                        id: UUID().uuidString,
                        user: User(
                            id: UUID().uuidString,
                            username: "user\(index)",
                            avatarURL: URL(string: "https://example.com/avatar\(index).jpg"),
                            bio: "Bio for user \(index)",
                            followersCount: Int.random(in: 100...1000),
                            followingCount: Int.random(in: 100...500)
                        ),
                        type: index % 3 == 0 ? .like : index % 3 == 1 ? .follow : .comment,
                        content: "Notification \(index) for page \(page): \(index % 3 == 0 ? "liked your post" : index % 3 == 1 ? "followed you" : "commented on your post")",
                        timestamp: Date().addingTimeInterval(-Double(index * 1800))
                    )
                }
                self.cache.setObject(notifications as NSArray, forKey: "notifications_page_\(page)" as NSString)
                promise(.success(notifications))
            }
        }
        .eraseToAnyPublisher()
    }
}
