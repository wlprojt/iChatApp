//
//  OnlineUsersStore.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 12/05/26.
//

import Foundation
internal import Combine

@MainActor
final class OnlineUsersStore: ObservableObject {
    static let shared = OnlineUsersStore()

    @Published var ids: [String] = []

    private init() {}

    func update(_ ids: [String]) {
        self.ids = ids
    }

    func isOnline(_ userId: String) -> Bool {
        ids.contains(userId)
    }
}
