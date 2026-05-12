//
//  ProfileCard.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//



import SwiftUI

struct ProfileCard: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        VStack {
            GlassCard {
                
                VStack(spacing: 20) {
                    
                    // 🔥 Lottie
                    LottieView(name: "welcome")
                        .frame(width: .infinity, height: 200)
                    
                    if let email = authVM.userEmail, !email.isEmpty {
                                    Text(email)
                            .foregroundColor(Color.white)
                                }
                    
                    // 🔥 Button
                    LogoutButton {
                        authVM.logout()
                    }
                    
                }
                .padding(20)
            }
        }
    }
}


struct LogoutButton: View {

    var onClick: () -> Void
    @State private var isPressed = false

    var body: some View {
        Text("Logout")
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(
                Color(.white.opacity(0.12))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 32)
                    .stroke(
                        Color.white.opacity(0.5),
                        lineWidth: 1
                    )
            )
            .clipShape(RoundedRectangle(cornerRadius: 32))
            .onTapGesture {
                onClick()
            }
    }
}
