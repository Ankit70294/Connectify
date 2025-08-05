import Combine
import Foundation

class FeedViewModel: ObservableObject {
    @Published var posts: [Post] = []
    @Published var isLoading: Bool = false
    @Published var error: Error?
    
    private let feedService: FeedServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    private var currentPage = 1
    
    init(feedService: FeedServiceProtocol = FeedService()) {
        self.feedService = feedService
    }
    
    func loadPosts() {
        guard !isLoading else { return }
        
        isLoading = true
        feedService.fetchPosts(page: currentPage)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.error = error
                }
            } receiveValue: { [weak self] newPosts in
                self?.posts.append(contentsOf: newPosts)
                self?.currentPage += 1
            }
            .store(in: &cancellables)
    }
    
    func refresh() {
        currentPage = 1
        posts.removeAll()
        loadPosts()
    }
}
