import Foundation
import Combine
import SwiftUI

@MainActor
class MovieViewModel: ObservableObject {
    @Published var movies: [Movie] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var favoriteIDs: Set<Int> = [] {
        didSet {
            saveFavorites()
        }
    }
    @Published var searchText: String = ""
    
    private var allMovies: [Movie] = []
    private var searchTask: Task<Void, Never>?
    private let favoritesKey = "favoriteMovieIDs"
    
    init() {
        loadFavorites()
    }
    
    func loadPopularMovies() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let fetchedMovies = try await TMDBService.shared.fetchPopularMovies()
            self.allMovies = fetchedMovies
            self.movies = fetchedMovies
        } catch {
            self.errorMessage = "Failed to load movies: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
    func search(query: String) {
        searchTask?.cancel()
        
        if query.trimmingCharacters(in: .whitespaces).isEmpty {
            movies = allMovies
            return
        }
        
        searchTask = Task {
            try? await Task.sleep(nanoseconds: 400_000_000)
            guard !Task.isCancelled else { return }
            
            do {
                let results = try await TMDBService.shared.searchMovies(query: query)
                if !Task.isCancelled {
                    self.movies = results
                    // Newly searched movies bhi allMovies mein merge karen taake favorite mil sake
                    for movie in results where !self.allMovies.contains(where: { $0.id == movie.id }) {
                        self.allMovies.append(movie)
                    }
                }
            } catch {
                if !Task.isCancelled {
                    self.errorMessage = "Search failed: \(error.localizedDescription)"
                }
            }
        }
    }
    
    func toggleFavorite(_ movie: Movie) {
        if favoriteIDs.contains(movie.id) {
            favoriteIDs.remove(movie.id)
        } else {
            favoriteIDs.insert(movie.id)
        }
    }
    
    func isFavorite(_ movie: Movie) -> Bool {
        favoriteIDs.contains(movie.id)
    }
    
    var favoriteMovies: [Movie] {
        allMovies.filter { favoriteIDs.contains($0.id) }
    }
    
    // MARK: - Persistence
    private func saveFavorites() {
        let idsArray = Array(favoriteIDs)
        UserDefaults.standard.set(idsArray, forKey: favoritesKey)
    }
    
    private func loadFavorites() {
        if let savedIDs = UserDefaults.standard.array(forKey: favoritesKey) as? [Int] {
            favoriteIDs = Set(savedIDs)
        }
    }
}
