import SwiftUI

struct ProfileView: View {
    @StateObject private var viewModel = ProfileViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 8) {
                    if let user = viewModel.user {
                        ProfileHeaderView(user: user)
                        
                        // Mock posts for profile
                        ForEach(1...20, id: \.self) { index in
                            VStack(alignment: .leading, spacing: 8) {
                                UserHeaderView(
                                    user: user,
                                    timestamp: Date().addingTimeInterval(-Double(index * 3600))
                                )
                                Text("Sample post \(index) from \(user.username). This is a longer post description to demonstrate scrolling content in the profile view.")
                                    .font(.body)
                                if index % 2 == 0 {
                                    Rectangle()
                                        .fill(Color.gray.opacity(0.3))
                                        .frame(height: 200)
                                        .overlay(Text("Image Placeholder"))
                                }
                            }
                            .padding()
                            .background(Color(.systemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .padding(.horizontal)
                        }
                    } else if viewModel.isLoading {
                        ProgressView()
                            .padding()
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Profile")
            .alert(item: Binding.constant(viewModel.error.map { IdentifiableError(error: $0) })) { error in
                Alert(title: Text("Error"), message: Text(error.error.localizedDescription))
            }
            .onAppear {
                viewModel.loadProfile()
            }
        }
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
    }
}
