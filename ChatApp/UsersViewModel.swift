//
//  UsersViewModel.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//

import Foundation
internal import Combine
import SwiftUI

@MainActor
final class UsersViewModel: ObservableObject {

    @Published var users: [ChatUserDto] = []

    @Published var onlineUsers: [String] = []

    @Published var loading: Bool = false

    private let authService = AuthService()

    // MARK: LOAD USERS

    func loadUsers() async {

        loading = true

        do {

            users = try await authService.getUsers()

        } catch {

            print("❌ Load users error:", error.localizedDescription)
        }

        loading = false
    }

    // MARK: CONNECT ONLINE USERS


    func connectOnlineUsers(token: String) {
        SocketManagerService.shared.connect(
            token: token,
            onMessage: { _ in },
            onOnlineUsers: { ids in
                Task { @MainActor in
                    OnlineUsersStore.shared.update(ids)
                    self.onlineUsers = ids
                }
            }
        )
    }
    
}
