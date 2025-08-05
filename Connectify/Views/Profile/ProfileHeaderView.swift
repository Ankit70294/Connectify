import SwiftUI

struct ProfileHeaderView: View {
    let user: User
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Circle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 80, height: 80)
                Spacer()
                VStack {
                    Text("\(user.followersCount)")
                        .font(.headline)
                    Text("Followers")
                        .font(.caption)
                }
                VStack {
                    Text("\(user.followingCount)")
                        .font(.headline)
                    Text("Following")
                        .font(.caption)
                }
            }
            Text(user.username)
                .font(.title2)
                .fontWeight(.bold)
            Text(user.bio)
                .font(.body)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal)
    }
}
