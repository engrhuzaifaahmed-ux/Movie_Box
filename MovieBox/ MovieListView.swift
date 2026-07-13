import SwiftUI

struct MovieListView: View {
    @EnvironmentObject var viewModel: MovieViewModel
    @EnvironmentObject var themeManager: ThemeManager
    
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
                        if !viewModel.searchText.isEmpty {
                            Button {
                                viewModel.searchText = ""
                                viewModel.search(query: "")
                                hideKeyboard()
                            } label: {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(themeManager.isDarkMode ? .white : .black)
                                    .frame(width: 36, height: 36)
                                    .background(themeManager.isDarkMode ? Color(white: 0.15) : Color(white: 0.9))
                                    .clipShape(Circle())
                            }
                            .transition(.scale.combined(with: .opacity))
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            HStack(spacing: 8) {
                                Image(systemName: viewModel.searchText.isEmpty ? "film.fill" : "magnifyingglass")
                                    .foregroundColor(.yellow)
                                    .font(.title2)
                                
                                Text(viewModel.searchText.isEmpty ? "MovieBox" : "Search Movies")
                                    .font(.system(size: 28, weight: .bold, design: .rounded))
                                    .foregroundColor(themeManager.isDarkMode ? .white : .black)
                            }
                        }
                        
                        Spacer()
                    }
                    .animation(.spring(response: 0.3, dampingFraction: 0.7), value: viewModel.searchText.isEmpty)
                    .padding(.horizontal)
                    .padding(.top, 12)
                    
                    // Search Bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        
                        TextField("Search movies...", text: $viewModel.searchText)
                            .foregroundColor(themeManager.isDarkMode ? .white : .black)
                            .onChange(of: viewModel.searchText) { _, newValue in
                                viewModel.search(query: newValue)
                            }
                        
                        if !viewModel.searchText.isEmpty {
                            Button {
                                viewModel.searchText = ""
                                viewModel.search(query: "")
                                hideKeyboard()
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(12)
                    .background(themeManager.isDarkMode ? Color(white: 0.15) : Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)
                    .padding(.top, 14)
                    .padding(.bottom, 12)
                    
                    if viewModel.isLoading {
                        Spacer()
                        ProgressView()
                            .tint(.yellow)
                        Spacer()
                    } else if let error = viewModel.errorMessage {
                        Spacer()
                        Text(error)
                            .foregroundColor(.red)
                        Spacer()
                    } else if viewModel.movies.isEmpty {
                        Spacer()
                        Text("No movies found")
                            .foregroundColor(.gray)
                        Spacer()
                    } else {
                        ScrollView {
                            LazyVGrid(columns: columns, spacing: 20) {
                                ForEach(viewModel.movies) { movie in
                                    NavigationLink {
                                        MovieDetailView(movie: movie)
                                    } label: {
                                        MovieGridCell(movie: movie, viewModel: viewModel, isDark: themeManager.isDarkMode)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
            .toolbar(viewModel.searchText.isEmpty ? .visible : .hidden, for: .tabBar)
            .animation(.easeInOut(duration: 0.25), value: viewModel.searchText.isEmpty)
            .task {
                await viewModel.loadPopularMovies()
            }
        }
    }
}

struct MovieGridCell: View {
    let movie: Movie
    @ObservedObject var viewModel: MovieViewModel
    let isDark: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .topTrailing) {
                AsyncImage(url: movie.posterURL) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(height: 220)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                
                Button {
                    viewModel.toggleFavorite(movie)
                } label: {
                    Image(systemName: viewModel.isFavorite(movie) ? "heart.fill" : "heart")
                        .foregroundColor(.red)
                        .padding(8)
                        .background(Color.black.opacity(0.5))
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
                .padding(8)
            }
            
            Text(movie.title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(isDark ? .white : .black)
                .lineLimit(1)
            
            if let rating = movie.voteAverage {
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .font(.caption)
                    Text(String(format: "%.1f", rating))
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
        }
    }
}

extension View {
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}

#Preview {
    MovieListView()
        .environmentObject(MovieViewModel())
        .environmentObject(ThemeManager())
}
