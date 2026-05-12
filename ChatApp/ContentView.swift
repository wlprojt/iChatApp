//
//  ContentView.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.

import SwiftUI

struct ContentView: View {

    @StateObject private var authVM = AuthViewModel()

    var body: some View {

        NavigationStack {

            ZStack {

                switch authVM.step {

                case .login:

                    LoginScreen()
                        .environmentObject(authVM)

                case .signup:

                    SignupScreen()
                        .environmentObject(authVM)

                case .otp(let email):

                    OtpScreen(email: email)
                        .environmentObject(authVM)

                case .home:

                    HomeScreen()
                        .environmentObject(authVM)

                case .profile:

                    ProfileScreen()
                        .environmentObject(authVM)

                case .forgotPassword:

                    ForgotPasswordScreen()
                        .environmentObject(authVM)

                case .users:

                    UsersScreen(
                        currentUserEmail: authVM.userEmail ?? "",
                        token: authVM.getToken() ?? ""
                    )

                case .chat(let receiverId):

                    ChatScreen(
                        receiverId: receiverId,
                        myUserId: KeychainStore.shared.getUserId() ?? "",
                        token: authVM.getToken() ?? ""
                    )
                }
            }
        }
    }
}
