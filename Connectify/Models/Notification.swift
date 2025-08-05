import Foundation

struct Notification: Identifiable, Equatable {
    let id: String
    let user: User
    let type: NotificationType
    let content: String
    let timestamp: Date
    
    // Explicit Equatable implementation
    static func ==(lhs: Notification, rhs: Notification) -> Bool {
        lhs.id == rhs.id &&
        lhs.user == rhs.user &&
        lhs.type == rhs.type &&
        lhs.content == rhs.content &&
        lhs.timestamp == rhs.timestamp
    }
}

enum NotificationType: Equatable {
    case like
    case follow
    case comment
}
