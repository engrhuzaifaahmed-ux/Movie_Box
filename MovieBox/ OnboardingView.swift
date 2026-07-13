//
//   OnboardingView.swift
//  MovieBox
//
//  Created by Huzaifa Ahmed on 13/07/2026.
//

import SwiftUI

struct OnboardingPage {
    let image: String
    let title: String
    let description: String
}

struct OnboardingView: View {
    @State private var currentPage = 0
    @Binding var showOnboarding: Bool

    let pages: [OnboardingPage] = [
        OnboardingPage(
            image: "film.stack",
            title: "Discover Movies",
            description: "Explore thousands of trending and popular movies from around the world."
        ),
        OnboardingPage(
            image: "star.fill",
            title: "Ratings & Reviews",
            description: "Check ratings, reviews, and details before you watch."
        ),
        OnboardingPage(
            image: "heart.fill",
            title: "Save Favorites",
            description: "Keep track of movies you love and want to watch later."
        )
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.black,
                    Color(red: 0.08, green: 0.08, blue: 0.18),
                    Color(red: 0.05, green: 0.05, blue: 0.1)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                // Skip button
                HStack {
                    Spacer()
                    if currentPage < pages.count - 1 {
                        Button {
                            withAnimation(.easeInOut) {
                                showOnboarding = false
                            }
                        } label: {
                            Text("Skip")
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.gray)
                        }
                        .padding(.trailing, 24)
                        .padding(.top, 16)
                    }
                }
                .frame(height: 44)

                TabView(selection: $currentPage) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        VStack(spacing: 28) {
                            Spacer()

                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.yellow.opacity(0.15), Color.clear],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .frame(width: 160, height: 160)

                                Image(systemName: pages[index].image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 84, height: 84)
                                    .foregroundColor(.white)
                            }

                            VStack(spacing: 12) {
                                Text(pages[index].title)
                                    .font(.system(size: 26, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)

                                Text(pages[index].description)
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                    .multilineTextAlignment(.center)
                                    .lineSpacing(4)
                                    .padding(.horizontal, 40)
                            }

                            Spacer()
                            Spacer()
                        }
                        .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))

                // Custom page indicator
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        Capsule()
                            .fill(index == currentPage ? Color.yellow : Color.gray.opacity(0.3))
                            .frame(width: index == currentPage ? 22 : 8, height: 8)
                            .animation(.spring(response: 0.4, dampingFraction: 0.7), value: currentPage)
                    }
                }
                .padding(.bottom, 32)

                Button {
                    if currentPage < pages.count - 1 {
                        withAnimation(.easeInOut) {
                            currentPage += 1
                        }
                    } else {
                        withAnimation(.easeInOut) {
                            showOnboarding = false
                        }
                    }
                } label: {
                    Text(currentPage == pages.count - 1 ? "Get Started" : "Next")
                        .font(.system(size: 17, weight: .semibold, design: .rounded))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.yellow)
                        .cornerRadius(14)
                        .padding(.horizontal, 32)
                }
                .padding(.bottom, 44)
            }
        }
    }
}

#Preview {
    OnboardingView(showOnboarding: .constant(true))
}
