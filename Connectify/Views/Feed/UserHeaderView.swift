import SwiftUI

struct UserHeaderView: View {
    let user: User
    let timestamp: Date
    
    var body: some View {
        HStack {
            Circle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 40)
            VStack(alignment: .leading) {
                Text(user.username)
                    .font(.headline)
                Text(timestamp, style: .relative)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            Spacer()
        }
    }
}
