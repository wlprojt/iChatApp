//
//  LocalUserStore.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//


import Foundation

enum LocalUserStore {

    private static let emailKey = "user_email"

    private static let userIdKey = "user_id"

    // MARK: EMAIL

    static func saveEmail(
        _ email: String
    ) {

        UserDefaults.standard.set(
            email,
            forKey: emailKey
        )
    }

    static func getEmail() -> String? {

        UserDefaults.standard.string(
            forKey: emailKey
        )
    }

    // MARK: USER ID

    static func saveUserId(
        _ userId: String
    ) {

        UserDefaults.standard.set(
            userId,
            forKey: userIdKey
        )
    }

    static func getUserId() -> String? {

        UserDefaults.standard.string(
            forKey: userIdKey
        )
    }

    // MARK: CLEAR

    static func clear() {

        UserDefaults.standard.removeObject(
            forKey: emailKey
        )

        UserDefaults.standard.removeObject(
            forKey: userIdKey
        )
    }
}
