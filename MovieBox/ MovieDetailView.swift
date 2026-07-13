//
//   MovieDetailView.swift
//  MovieBox
//
//  Created by Huzaifa Ahmed on 13/07/2026.
//

import SwiftUI

struct MovieDetailView: View {
    let movie: Movie
    @EnvironmentObject var viewModel: MovieViewModel
    @EnvironmentObject var themeManager: ThemeManager
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack(alignment: .topLeading) {
            (themeManager.isDarkMode ? Color.black : Color(white: 0.96))
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    ZStack(alignment: .bottomLeading) {
                        AsyncImage(url: movie.posterURL) { image in
                            image.resizable().scaledToFill()
                        } placeholder: {
                            Color.gray.opacity(0.3)
                        }
                        .frame(height: 420)
                        .clipped()

                        LinearGradient(
                            colors: [.clear, (themeManager.isDarkMode ? Color.black : Color(white: 0.96))],
                            startPoint: .center,
                            endPoint: .bottom
                        )
                        .frame(height: 420)
                    }

                    VStack(alignment: .leading, spacing: 18) {
                        Text(movie.title)
                            .font(.system(size: 26, weight: .bold, design: .rounded))
                            .foregroundColor(themeManager.isDarkMode ? .white : .black)

                        HStack(spacing: 16) {
                            if let rating = movie.voteAverage {
                                HStack(spacing: 4) {
                                    Image(systemName: "star.fill")
                                        .foregroundColor(.yellow)
                                        .font(.subheadline)
                                    Text(String(format: "%.1f", rating))
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                        .foregroundColor(themeManager.isDarkMode ? .white : .black)
                                }
                            }

                            if let releaseDate = movie.releaseDate, !releaseDate.isEmpty {
                                HStack(spacing: 4) {
                                    Image(systemName: "calendar")
                                        .foregroundColor(.gray)
                                        .font(.subheadline)
                                    Text(releaseDate)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                            }

                            Spacer()

                            Button {
                                viewModel.toggleFavorite(movie)
                            } label: {
                                Image(systemName: viewModel.isFavorite(movie) ? "heart.fill" : "heart")
                                    .font(.title3)
                                    .foregroundColor(.red)
                                    .padding(10)
                                    .background(themeManager.isDarkMode ? Color(white: 0.15) : Color.white)
                                    .clipShape(Circle())
                            }
                        }

                        Divider()
                            .background(Color.gray.opacity(0.3))

                        VStack(alignment: .leading, spacing: 10) {
                            Text("Overview")
                                .font(.headline)
                                .foregroundColor(themeManager.isDarkMode ? .white : .black)

                            Text(movie.overview.isEmpty ? "No description available." : movie.overview)
                                .font(.body)
                                .foregroundColor(.gray)
                                .lineSpacing(5)
                        }

                        Spacer(minLength: 40)
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                }
            }
            .ignoresSafeArea(edges: .top)

            // Back button
            Button {
                dismiss()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 36, height: 36)
                    .background(Color.black.opacity(0.5))
                    .clipShape(Circle())
            }
            .padding(.leading, 16)
            .padding(.top, 12)
        }
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .tabBar)
    }
}

#Preview {
    NavigationStack {
        MovieDetailView(movie: Movie(id: 1, title: "Sample Movie", overview: "This is a sample overview of the movie describing its plot and story.", posterPath: nil, releaseDate: "2026-01-01", voteAverage: 8.2))
            .environmentObject(MovieViewModel())
            .environmentObject(ThemeManager())
    }
}
