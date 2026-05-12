//
//  KeychainStore.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//

import Foundation
import Security





final class KeychainStore {
    static let shared = KeychainStore()
    private init() {}

    private let service = "com.codepillars.chatapp"

    private let tokenAccount = "jwt_token"
    private let userIdAccount = "user_id"

    func saveToken(_ token: String) {
        save(value: token, account: tokenAccount)
    }

    func getToken() -> String? {
        get(account: tokenAccount)
    }

    func saveUserId(_ userId: String) {
        save(value: userId, account: userIdAccount)
    }

    func getUserId() -> String? {
        get(account: userIdAccount)
    }

    func clearAll() {
        delete(account: tokenAccount)
        delete(account: userIdAccount)
    }

    private func save(value: String, account: String) {
        let data = Data(value.utf8)

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]

        SecItemDelete(query as CFDictionary)

        let add: [String: Any] = query.merging([
            kSecValueData as String: data
        ]) { $1 }

        SecItemAdd(add as CFDictionary, nil)
    }

    private func get(account: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var item: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &item)

        guard status == errSecSuccess,
              let data = item as? Data else {
            return nil
        }

        return String(data: data, encoding: .utf8)
    }

    private func delete(account: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]

        SecItemDelete(query as CFDictionary)
    }
}
