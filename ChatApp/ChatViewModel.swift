//
//  ChatViewModel.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//

import Foundation
internal import Combine

@MainActor
final class ChatViewModel: ObservableObject {

    @Published var messages: [ChatMessage] = []
    @Published var onlineUsers: [String] = []
    @Published var username: String = "User"
    @Published var userImage: String = ""
    @Published var loading: Bool = false

    private let authService = AuthService()

    func loadMessages(receiverId: String) async {
        loading = true
        defer { loading = false }

        do {
            let result = try await authService.getMessages(userId: receiverId)
            messages = result.map { $0.toChatMessage() }
        } catch {
            print("❌ Load messages error:", error.localizedDescription)
        }
    }

    func loadReceiverInfo(receiverId: String) async {
        do {
            let users = try await authService.getUsers()

            if let user = users.first(where: { $0.id == receiverId }) {
                username = user.name ?? "User"
                userImage = user.image ?? ""
            }
        } catch {
            print("❌ Receiver info error:", error.localizedDescription)
        }
    }

    func connect(token: String) {
        SocketManagerService.shared.connect(
            token: token,
            onMessage: { [weak self] json in
                guard let self else { return }

                let id = (json["_id"] as? String) ?? (json["id"] as? String) ?? UUID().uuidString
                let senderId = (json["senderId"] as? String) ?? (json["userId"] as? String) ?? ""
                let clientId = (json["clientId"] as? String) ?? ""

                let text = (json["text"] as? String) ?? ""
                let imageUrl = (json["imageUrl"] as? String) ?? ""
                let receiverId = (json["receiverId"] as? String) ?? ""
                let createdAt = (json["createdAt"] as? String) ?? (json["time"] as? String) ?? ""

                let message = ChatMessage(
                    id: id,
                    text: text,
                    imageUrl: imageUrl,
                    userId: senderId,
                    receiverId: receiverId,
                    name: "",
                    email: "",
                    image: "",
                    time: createdAt,
                    clientId: clientId
                )

                Task { @MainActor in
                    let myId = KeychainStore.shared.getUserId() ?? ""

                    if !clientId.isEmpty,
                       self.messages.contains(where: { $0.clientId == clientId }) {
                        return
                    }

                    if senderId == myId {
                        return
                    }

                    if self.messages.contains(where: { $0.id == id }) {
                        return
                    }

                    self.messages.append(message)
                }
            },
            onOnlineUsers: { [weak self] ids in
                        Task { @MainActor in
                            OnlineUsersStore.shared.update(ids)
                            self?.onlineUsers = ids
                        }
                    }
        )
    }

    func sendMessage(receiverId: String, text: String) {
        let myId = KeychainStore.shared.getUserId() ?? ""
        let clientId = UUID().uuidString
        let now = ISO8601DateFormatter().string(from: Date())

        let localMessage = ChatMessage(
            id: clientId,
            text: text,
            imageUrl: "",
            userId: myId,
            receiverId: receiverId,
            name: "",
            email: "",
            image: "",
            time: now,
            clientId: clientId
        )

        messages.append(localMessage)

        SocketManagerService.shared.sendMessage(
            receiverId: receiverId,
            text: text,
            imageUrl: "",
            clientId: clientId
        )
    }

    func sendImage(receiverId: String, imageUrl: String) {
        let myId = KeychainStore.shared.getUserId() ?? ""
        let clientId = UUID().uuidString
        let now = ISO8601DateFormatter().string(from: Date())

        let localMessage = ChatMessage(
            id: clientId,
            text: "",
            imageUrl: imageUrl,
            userId: myId,
            receiverId: receiverId,
            name: "",
            email: "",
            image: "",
            time: now,
            clientId: clientId
        )

        messages.append(localMessage)

        SocketManagerService.shared.sendMessage(
            receiverId: receiverId,
            text: "",
            imageUrl: imageUrl,
            clientId: clientId
        )
    }
}
