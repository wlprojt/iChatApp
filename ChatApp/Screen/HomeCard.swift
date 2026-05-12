//
//  HomeCard.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//

import SwiftUI
import Lottie

struct HomeCard: View {
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        VStack {
            GlassCard {
                
                VStack(spacing: 20) {
                    
                    // 🔥 Lottie
                    LottieView(name: "chatbot")
                        .frame(width: .infinity, height: 250)
                    
                    // 🔥 Button
                    GlassButton {
                        withAnimation {
                            if let email = authVM.userEmail, !email.isEmpty {
                                                            authVM.step = .profile
                                                        } else {
                                                            authVM.step = .login
                                                        }
                            }
                    }
                    
                }
                .padding(20)
            }
        }
    }
}


struct GlassButton: View {

    var onClick: () -> Void
    @State private var isPressed = false

    var body: some View {
        Text("Go To Dashboard")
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
