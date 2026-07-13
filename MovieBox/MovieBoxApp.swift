//
//  MovieBoxApp.swift
//  MovieBox
//
//  Created by Huzaifa Ahmed on 13/07/2026.
//

import SwiftUI

@main
struct MovieBoxApp: App {
    @StateObject private var themeManager = ThemeManager()
    @StateObject private var userProfile = UserProfile()
    @StateObject private var viewModel = MovieViewModel()

    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    @State private var showSplash = true

    var body: some Scene {
        WindowGroup {
            Group {
                if showSplash {
                    SplashScreenView()
                        .onAppear {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                withAnimation {
                                    showSplash = false
                                }
                            }
                        }
                } else if hasSeenOnboarding {
                    ContentView()
                } else {
                    OnboardingView(showOnboarding: Binding(
                        get: { !hasSeenOnboarding },
                        set: { newValue in hasSeenOnboarding = !newValue }
                    ))
                }
            }
            .environmentObject(themeManager)
            .environmentObject(userProfile)
            .environmentObject(viewModel)
            .preferredColorScheme(themeManager.isDarkMode ? .dark : .light)
        }
    }
}
