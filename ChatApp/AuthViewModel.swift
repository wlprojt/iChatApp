//
//  AuthViewModel.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//



import Foundation
import SwiftUI
internal import Combine

enum AuthFlowStep {

    case login
    case signup
    case otp(email: String)

    case home
    case profile
    case forgotPassword

    case users

    case chat(receiverId: String)
}

@MainActor
final class AuthViewModel: ObservableObject {

    // ✅ start with booting so login won't flash
    @Published var step: AuthFlowStep = .home

    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var toastMessage: String? = nil

    @Published var name: String = ""
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var otp: String = ""

    @Published var userEmail: String? = nil

    private let service = AuthService()
    
    init() {
        restoreSession()
    }
    
    func restoreSession() {
        let token = KeychainStore.shared.getToken()

        if let token, !token.isEmpty,
           let savedEmail = LocalUserStore.getEmail(), !savedEmail.isEmpty {

            userEmail = savedEmail

        }
    }


    // MARK: - Email Login
    func login() async {
        let cleanEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanEmail.isEmpty, !password.isEmpty else { return }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let res = try await service.signIn(email: cleanEmail, password: password)
            KeychainStore.shared.saveToken(res.token)
            userEmail = res.user.email
            LocalUserStore.saveEmail(res.user.email)
            KeychainStore.shared.saveUserId(
                res.user.id
            )
            toastMessage = "Login Successful"
            step = .users
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? "Login failed"
        }
    }

    func signup() async {
        let cleanEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !name.isEmpty, !cleanEmail.isEmpty, !password.isEmpty else { return }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            try await service.signUp(name: name, email: cleanEmail, password: password)
            toastMessage = "OTP Sent"
            step = .otp(email: cleanEmail)
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? "Signup failed"
        }
    }

    func verifyOtp() async {
        guard case .otp(let otpEmail) = step else { return }
        guard !otp.isEmpty else { return }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let res = try await service.verifyOtp(email: otpEmail, otp: otp)
            let me = try await service.me()
            if res.ok {
                KeychainStore.shared.saveToken(res.token)
                userEmail = otpEmail
                LocalUserStore.saveEmail(otpEmail)
                KeychainStore.shared.saveUserId(
                    me.id
                )
                toastMessage = "OTP Verified"
                step = .users
            } else {
                errorMessage = "Invalid OTP"
            }
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? "OTP verify failed"
        }
    }

    func resendOtp() async {
        guard case .otp(let otpEmail) = step else { return }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            try await service.resendOtp(email: otpEmail)
            toastMessage = "OTP Resent"
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? "Resend OTP failed"
        }
    }

    func sendResetLink() async {
        let cleanEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanEmail.isEmpty else { return }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            try await service.forgotPassword(email: cleanEmail)
            toastMessage = "Reset link sent"
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? "Failed to send reset link"
        }
    }

    func googleLogin(idToken: String) async {
        guard !idToken.isEmpty else { return }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let res = try await service.googleLogin(idToken: idToken)
            KeychainStore.shared.saveToken(res.token)
            userEmail = res.user.email
            LocalUserStore.saveEmail(res.user.email)
            KeychainStore.shared.saveUserId(
                res.user.id
            )
            toastMessage = "Login Successful"
            step = .users
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? "Google login failed"
        }
    }
    
    func getToken() -> String? {
        KeychainStore.shared.getToken()
    }
    
    func getUserId() -> String? {
        KeychainStore.shared.getUserId()
    }

    func logout() {
        KeychainStore.shared.clearAll()
        userEmail = nil
        LocalUserStore.clear()
        name = ""
        email = ""
        password = ""
        otp = ""
        step = .home
    }

    func goToLogin() { step = .login }
    func goToSignup() { step = .signup }
}
