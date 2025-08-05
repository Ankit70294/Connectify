import SwiftUI

protocol FeedItemView: View {
    init(post: Post)
    static var supportedType: PostType { get }
}

struct TextFeedItemView: FeedItemView {
    static let supportedType: PostType = .text
    let post: Post
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            UserHeaderView(user: post.user, timestamp: post.timestamp)
            Text(post.content)
                .font(.body)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal)
    }
}

struct ImageFeedItemView: FeedItemView {
    static let supportedType: PostType = .image
    let post: Post
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            UserHeaderView(user: post.user, timestamp: post.timestamp)
            Text(post.content)
                .font(.body)
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .frame(height: 200)
                .overlay(Text("Image Placeholder"))
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal)
    }
}

struct VideoPreviewFeedItemView: FeedItemView {
    static let supportedType: PostType = .videoPreview
    let post: Post
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            UserHeaderView(user: post.user, timestamp: post.timestamp)
            Text(post.content)
                .font(.body)
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .frame(height: 200)
                .overlay(Text("Video Preview Placeholder"))
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(.horizontal)
    }
}
