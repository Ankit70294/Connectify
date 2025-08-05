import SwiftUI

struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()
    
    private let feedItemTypes: [PostType: any FeedItemView.Type] = [
        .text: TextFeedItemView.self,
        .image: ImageFeedItemView.self,
        .videoPreview: VideoPreviewFeedItemView.self
    ]
    
    var body: some View {
        NavigationView {
            feedContent
                .navigationTitle("Feed")
                .alert(item: Binding.constant(viewModel.error.map { IdentifiableError(error: $0) })) { error in
                    Alert(title: Text("Error"), message: Text(error.error.localizedDescription))
                }
                .onAppear {
                    viewModel.loadPosts()
                }
        }
    }
    
    @ViewBuilder
    private var feedContent: some View {
        ScrollView {
            feedList
                .padding(.vertical)
        }
        .refreshable {
            await withCheckedContinuation { continuation in
                viewModel.refresh()
                continuation.resume()
            }
        }
    }
    
    @ViewBuilder
    private var feedList: some View {
        LazyVStack(spacing: 8) {
            ForEach(viewModel.posts) { post in
                makeFeedItemView(for: post)
                    .onAppear {
                        if viewModel.posts.last == post {
                            viewModel.loadPosts()
                        }
                    }
            }
            
            if viewModel.isLoading {
                ProgressView()
                    .padding()
            }
        }
    }
    
    @ViewBuilder
    private func makeFeedItemView(for post: Post) -> some View {
        if let viewType = feedItemTypes[post.type] {
            AnyView(viewType.init(post: post))
        } else {
            EmptyView()
        }
    }
}

struct FeedView_Previews: PreviewProvider {
    static var previews: some View {
        FeedView()
    }
}
