import SwiftUI

struct NotificationItemView: View {
    let notification: Notification
    
    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 40)
            VStack(alignment: .leading, spacing: 4) {
                Text(notification.user.username)
                    .font(.headline)
                Text(notification.content)
                    .font(.body)
                Text(notification.timestamp, style: .relative)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            Spacer()
            Image(systemName: notification.type == .like ? "heart.fill" : notification.type == .follow ? "person.fill" : "bubble.left.fill")
                .foregroundColor(.blue)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal)
    }
}
