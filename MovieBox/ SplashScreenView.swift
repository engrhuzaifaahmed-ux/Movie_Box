import SwiftUI

struct SplashScreenView: View {
    @State private var opacity = 0.0
    @State private var scale = 0.7
    @State private var logoRotation = -8.0
    @State private var taglineOffset: CGFloat = 12
    @State private var taglineOpacity = 0.0
    @State private var glowOpacity = 0.0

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

            // Soft glow behind the logo
            Circle()
                .fill(Color.white.opacity(0.08))
                .frame(width: 220, height: 220)
                .blur(radius: 60)
                .opacity(glowOpacity)

            VStack(spacing: 18) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color.white.opacity(0.08), Color.clear],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(width: 120, height: 120)

                    Image(systemName: "film.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70, height: 70)
                        .foregroundColor(.white)
                        .rotationEffect(.degrees(logoRotation))
                        .shadow(color: .black.opacity(0.3), radius: 12, y: 4)
                }

                VStack(spacing: 6) {
                    Text("MovieBox")
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .tracking(0.5)

                    Text("DISCOVER · WATCH · ENJOY")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundColor(.gray)
                        .tracking(2)
                        .offset(y: taglineOffset)
                        .opacity(taglineOpacity)
                }
            }
            .scaleEffect(scale)
            .opacity(opacity)

            // Bottom loading indicator
            VStack {
                Spacer()
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .yellow.opacity(0.7)))
                    .scaleEffect(0.9)
                    .opacity(opacity)
                    .padding(.bottom, 50)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.65)) {
                opacity = 1.0
                scale = 1.0
                logoRotation = 0
            }
            withAnimation(.easeOut(duration: 0.6).delay(0.4)) {
                taglineOffset = 0
                taglineOpacity = 1.0
            }
            withAnimation(.easeIn(duration: 1.2).delay(0.2)) {
                glowOpacity = 1.0
            }
        }
    }
}

#Preview {
    SplashScreenView()
}
