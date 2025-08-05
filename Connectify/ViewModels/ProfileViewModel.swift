import Combine
import Foundation

class ProfileViewModel: ObservableObject {
    @Published var user: User?
    @Published var isLoading: Bool = false
    @Published var error: Error?
    
    private let feedService: FeedServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(feedService: FeedServiceProtocol = FeedService()) {
        self.feedService = feedService
    }
    
    func loadProfile() {
        guard !isLoading else { return }
        
        isLoading = true
        feedService.fetchUserProfile()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.error = error
                }
            } receiveValue: { [weak self] user in
                self?.user = user
            }
            .store(in: &cancellables)
    }
}
