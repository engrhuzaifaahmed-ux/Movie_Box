import SwiftUI
 
struct FavoritesView: View {
    @EnvironmentObject var viewModel: MovieViewModel
    @EnvironmentObject var themeManager: ThemeManager
    @Binding var selectedTab: Int
    
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                (themeManager.isDarkMode ? Color.black : Color(white: 0.96))
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header with Back Button
                    HStack(spacing: 12) {
                        Button {
                            selectedTab = 0
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(themeManager.isDarkMode ? .white : .black)
                                .frame(width: 36, height: 36)
                                .background(themeManager.isDarkMode ? Color(white: 0.15) : Color(white: 0.9))
                                .clipShape(Circle())
                        }
                        
                        HStack(spacing: 8) {
                            Image(systemName: "heart.fill")
                                .foregroundColor(.red)
                                .font(.title2)
                            
                            Text("Favorites")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(themeManager.isDarkMode ? .white : .black)
                        }
                        
                        Spacer()
                    }
                    .padding(.horizontal)
                    .padding(.top, 12)
                    .padding(.bottom, 12)
                    
                    if viewModel.favoriteMovies.isEmpty {
                        Spacer()
                        VStack(spacing: 12) {
                            Image(systemName: "heart.slash")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 50, height: 50)
                                .foregroundColor(.gray)
                            Text("No favorites yet")
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    } else {
                        ScrollView {
                            LazyVGrid(columns: columns, spacing: 20) {
                                ForEach(viewModel.favoriteMovies) { movie in
                                    MovieGridCell(movie: movie, viewModel: viewModel, isDark: themeManager.isDarkMode)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}
 
#Preview {
    FavoritesView(selectedTab: .constant(1))
        .environmentObject(MovieViewModel())
        .environmentObject(ThemeManager())
}
 
