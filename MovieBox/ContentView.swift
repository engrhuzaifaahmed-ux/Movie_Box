import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = MovieViewModel()
    @StateObject private var userProfile = UserProfile()
    @StateObject private var themeManager = ThemeManager()
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            MovieListView()
                .tabItem {
                    Label("Movies", systemImage: "film")
                }
                .tag(0)
            
            FavoritesView(selectedTab: $selectedTab)
                .tabItem {
                    Label("Favorites", systemImage: "heart.fill")
                }
                .tag(1)
            
            SettingsView(selectedTab: $selectedTab)
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(2)
        }
        .environmentObject(viewModel)
        .environmentObject(userProfile)
        .environmentObject(themeManager)
        .preferredColorScheme(themeManager.isDarkMode ? .dark : .light)
        .tint(.yellow)
    }
}

#Preview {
    ContentView()
}
