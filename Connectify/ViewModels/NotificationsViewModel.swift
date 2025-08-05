import Combine
import Foundation

class NotificationsViewModel: ObservableObject {
    @Published var notifications: [Notification] = []
    @Published var isLoading: Bool = false
    @Published var error: Error?
    
    private let feedService: FeedServiceProtocol
    private var cancellables = Set<AnyCancellable>()
    private var currentPage = 1
    
    init(feedService: FeedServiceProtocol = FeedService()) {
        self.feedService = feedService
    }
    
    func loadNotifications() {
        guard !isLoading else { return }
        
        isLoading = true
        feedService.fetchNotifications(page: currentPage)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.error = error
                }
            } receiveValue: { [weak self] newNotifications in
                self?.notifications.append(contentsOf: newNotifications)
                self?.currentPage += 1
            }
            .store(in: &cancellables)
    }
    
    func refresh() {
        currentPage = 1
        notifications.removeAll()
        loadNotifications()
    }
}
