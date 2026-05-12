//
//  AuthService.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//


import Foundation

final class AuthService {
    private let api = APIClient.shared

    func signUp(name: String, email: String, password: String) async throws {
        _ = try await api.request(
            path: "api/auth/register",
            method: "POST",
            body: SignUpRequest(name: name, email: email, password: password),
            responseType: EmptyResponse.self
        )
    }

    func signIn(email: String, password: String) async throws -> TokenResponse {
        try await api.request(
            path: "api/auth/login",
            method: "POST",
            body: AuthRequest(email: email, password: password),
            responseType: TokenResponse.self
        )
    }

    func verifyOtp(email: String, otp: String) async throws -> OtpResponse {
        try await api.request(
            path: "api/auth/verify-otp",
            method: "POST",
            body: VerifyOtpRequest(email: email, otp: otp),
            responseType: OtpResponse.self
        )
    }

    func resendOtp(email: String) async throws {
        _ = try await api.request(
            path: "api/auth/resend-otp",
            method: "POST",
            body: ResendOtpRequest(email: email),
            responseType: EmptyResponse.self
        )
    }

    func forgotPassword(email: String) async throws {
        _ = try await api.request(
            path: "api/auth/forgot-password",
            method: "POST",
            body: ForgotPasswordRequest(email: email),
            responseType: EmptyResponse.self
        )
    }

    func googleLogin(idToken: String) async throws -> GoogleLoginResponse {
        try await api.request(
            path: "api/auth/google",
            method: "POST",
            body: GoogleLoginRequest(idToken: idToken),
            responseType: GoogleLoginResponse.self
        )
    }

    func me() async throws -> UserMeResponse {
        try await api.request(
            path: "api/auth/me",
            method: "GET",
            requiresAuth: true,
            responseType: UserMeResponse.self
        )
    }

    func getUsers() async throws -> [ChatUserDto] {
        try await api.request(
            path: "api/users",
            method: "GET",
            requiresAuth: true,
            responseType: [ChatUserDto].self
        )
    }

    func getMessages(userId: String) async throws -> [MessageDto] {
        try await api.request(
            path: "api/messages/\(userId)",
            method: "GET",
            requiresAuth: true,
            responseType: [MessageDto].self
        )
    }
}

struct EmptyResponse: Codable {}

struct UserMeResponse: Codable {
    let id: String
    let name: String
    let email: String
    let emailVerified: Bool
    let createdAt: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name
        case email
        case emailVerified
        case createdAt
    }
}

struct ChatUserDto: Codable, Identifiable {

    let id: String
    let name: String?
    let email: String
    let image: String?
    let provider: String?
    let emailVerified: Bool

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name
        case email
        case image
        case provider
        case emailVerified
    }
}



struct MessageDto: Codable, Identifiable {

    let id: String
    let senderId: String
    let receiverId: String
    let text: String?
    let imageUrl: String?
    let senderName: String?
    let senderEmail: String?
    let senderImage: String?
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case senderId
        case receiverId
        case text
        case imageUrl
        case senderName
        case senderEmail
        case senderImage
        case createdAt
    }
}



struct ChatMessage: Identifiable, Codable {

    var id: String = ""
    var text: String = ""
    var imageUrl: String = ""
    var userId: String = ""
    var receiverId: String = ""
    var name: String = ""
    var email: String = ""
    var image: String = ""
    var time: String = ""
    var clientId: String = ""
}

extension MessageDto {

    func toChatMessage() -> ChatMessage {
        ChatMessage(
            id: id,
            text: text ?? "",
            imageUrl: imageUrl ?? "",
            userId: senderId,
            receiverId: receiverId,
            name: senderName ?? "",
            email: senderEmail ?? "",
            image: senderImage ?? "",
            time: createdAt
        )
    }
}
