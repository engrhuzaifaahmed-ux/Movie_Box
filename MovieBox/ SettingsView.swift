//
//   SettingsView.swift
//  MovieBox
//
//  Created by Huzaifa Ahmed on 13/07/2026.
//

import SwiftUI
import PhotosUI

struct SettingsView: View {
    @EnvironmentObject var userProfile: UserProfile
    @EnvironmentObject var themeManager: ThemeManager
    @Binding var selectedTab: Int
    
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var isEditingName = false
    @State private var tempName = ""
    @State private var showPrivacyPolicy = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                (themeManager.isDarkMode ? Color.black : Color(white: 0.96))
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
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
                            
                            Text("Settings")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(themeManager.isDarkMode ? .white : .black)
                            
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.top, 12)
                        
                        // Profile Section
                        VStack(spacing: 16) {
                            PhotosPicker(selection: $selectedPhoto, matching: .images) {
                                ZStack(alignment: .bottomTrailing) {
                                    userProfile.profileImage
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 100, height: 100)
                                        .clipShape(Circle())
                                        .foregroundColor(.gray)
                                    
                                    Image(systemName: "camera.fill")
                                        .font(.system(size: 14))
                                        .foregroundColor(.black)
                                        .padding(6)
                                        .background(Color.gray)
                                        .clipShape(Circle())
                                }
                            }
                            .onChange(of: selectedPhoto) { _, newItem in
                                Task {
                                    if let data = try? await newItem?.loadTransferable(type: Data.self) {
                                        userProfile.setProfileImage(from: data)
                                    }
                                }
                            }
                            if isEditingName {
                                HStack {
                                    TextField("Enter your name", text: $tempName)
                                        .textFieldStyle(.roundedBorder)
                                        .frame(maxWidth: 220)
                                    
                                    Button("Save") {
                                        if !tempName.trimmingCharacters(in: .whitespaces).isEmpty {
                                            userProfile.userName = tempName
                                        }
                                        isEditingName = false
                                    }
                                    .foregroundColor(.gray)
                                    .fontWeight(.semibold)
                                }
                            } else {
                                Button {
                                    tempName = userProfile.userName
                                    isEditingName = true
                                } label: {
                                    HStack(spacing: 6) {
                                        Text(userProfile.userName)
                                            .font(.title3)
                                            .fontWeight(.semibold)
                                            .foregroundColor(themeManager.isDarkMode ? .white : .black)
                                        
                                        Image(systemName: "pencil")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                    }
                                }
                            }
                        }
                        .padding(.top, 8)
                        
                        // Settings Options
                        VStack(spacing: 0) {
                            SettingsRow(
                                icon: themeManager.isDarkMode ? "moon.fill" : "sun.max.fill",
                                iconColor: .gray,
                                title: "Dark Mode",
                                isDark: themeManager.isDarkMode
                            ) {
                                Toggle("", isOn: $themeManager.isDarkMode)
                                    .labelsHidden()
                                    .tint(.gray)
                            }
                            
                            Divider().background(Color.gray.opacity(0.3))
                            
                            Button {
                                showPrivacyPolicy = true
                            } label: {
                                SettingsRow(
                                    icon: "hand.raised.fill",
                                    iconColor: .blue,
                                    title: "Privacy Policy",
                                    isDark: themeManager.isDarkMode
                                ) {
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.gray)
                                }
                            }
                        }
                        .background(themeManager.isDarkMode ? Color(white: 0.12) : Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .padding(.horizontal)
                        
                        Text("MovieBox v1.0")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .padding(.top, 12)
                        
                        Spacer(minLength: 40)
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showPrivacyPolicy) {
                PrivacyPolicyView()
            }
        }
    }
}

struct SettingsRow<Content: View>: View {
    let icon: String
    let iconColor: Color
    let title: String
    let isDark: Bool
    @ViewBuilder let content: Content
    
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .foregroundColor(iconColor)
                .frame(width: 28, height: 28)
                .background(iconColor.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            Text(title)
                .foregroundColor(isDark ? .white : .black)
            
            Spacer()
            
            content
        }
        .padding()
    }
}

#Preview {
    SettingsView(selectedTab: .constant(2))
        .environmentObject(UserProfile())
        .environmentObject(ThemeManager())
}
