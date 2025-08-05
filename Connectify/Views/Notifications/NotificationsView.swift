import SwiftUI

struct NotificationsView: View {
    @StateObject private var viewModel = NotificationsViewModel()
    
    var body: some View {
        NavigationView {
            notificationsContent
                .navigationTitle("Notifications")
                .alert(item: Binding.constant(viewModel.error.map { IdentifiableError(error: $0) })) { error in
                    Alert(title: Text("Error"), message: Text(error.error.localizedDescription))
                }
                .onAppear {
                    viewModel.loadNotifications()
                }
        }
    }
    
    @ViewBuilder
    private var notificationsContent: some View {
        ScrollView {
            notificationsList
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
    private var notificationsList: some View {
        LazyVStack(spacing: 8) {
            ForEach(viewModel.notifications) { notification in
                NotificationItemView(notification: notification)
                    .onAppear {
                        if viewModel.notifications.last == notification {
                            viewModel.loadNotifications()
                        }
                    }
            }
            
            if viewModel.isLoading {
                ProgressView()
                    .padding()
            }
        }
    }
}

struct NotificationsView_Previews: PreviewProvider {
    static var previews: some View {
        NotificationsView()
    }
}
