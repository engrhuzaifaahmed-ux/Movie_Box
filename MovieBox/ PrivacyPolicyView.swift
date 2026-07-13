//
//   PrivacyPolicyView.swift
//  MovieBox
//
//  Created by Huzaifa Ahmed on 13/07/2026.
//
import SwiftUI

struct PrivacyPolicyView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Privacy Policy")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Last updated: July 2026")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    Group {
                        PolicySection(
                            title: "1. Information We Collect",
                            content: "MovieBox stores your display name and profile picture locally on your device. We do not collect or transmit this information to any external server."
                        )
                        
                        PolicySection(
                            title: "2. Movie Data",
                            content: "Movie information, posters, and ratings are provided by The Movie Database (TMDB) API. MovieBox does not control or store this third-party data beyond temporary display purposes."
                        )
                        
                        PolicySection(
                            title: "3. Favorites",
                            content: "Your favorite movies list is saved locally on your device using standard iOS storage. This data is not shared with any third party."
                        )
                        
                        PolicySection(
                            title: "4. Photo Access",
                            content: "MovieBox requests access to your photo gallery only when you choose to update your profile picture. No photos are uploaded or shared externally."
                        )
                        
                        PolicySection(
                            title: "5. Third-Party Services",
                            content: "This app uses the TMDB API. Please refer to TMDB's own privacy policy for details on how they handle data related to their service."
                        )
                        
                        PolicySection(
                            title: "6. Contact",
                            content: "If you have any questions about this Privacy Policy, please contact the developer through the app store listing."
                        )
                    }
                }
                .padding()
            }
            .navigationTitle("Privacy Policy")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct PolicySection: View {
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.headline)
            Text(content)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    PrivacyPolicyView()
}
