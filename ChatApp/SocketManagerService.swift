//
//  SocketManagerService.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//

import Foundation
import SocketIO

final class SocketManagerService {
    
    static let shared = SocketManagerService()
    
    private let serverURL = URL(string: "http://192.168.29.136:3000")!
    
    private var manager: SocketManager?
    private var socket: SocketIOClient?
    
    private init() {}
    
    func connect(
        token: String,
        onMessage: @escaping ([String: Any]) -> Void,
        onOnlineUsers: @escaping ([String]) -> Void = { _ in }
    ) {
        if socket?.status == .connected {
            addListeners(
                onMessage: onMessage,
                onOnlineUsers: onOnlineUsers
            )
            return
        }
        
        manager = SocketManager(
            socketURL: serverURL,
            config: [
                .path("/socket.io"),
                .compress,
                .reconnects(true),
                .forceWebsockets(true),
                .extraHeaders([
                    "Cookie": "token=\(token)"
                ])
            ]
        )
        
        socket = manager?.defaultSocket
        
        addListeners(
            onMessage: onMessage,
            onOnlineUsers: onOnlineUsers
        )
        
        socket?.connect()
    }
    
    private func addListeners(
        onMessage: @escaping ([String: Any]) -> Void,
        onOnlineUsers: @escaping ([String]) -> Void
    ) {
        socket?.off("receive-message")
        socket?.off("online-users")

        socket?.on(clientEvent: .connect) { [weak self] _, _ in
            print("✅ Socket connected:", self?.socket?.sid ?? "")
        }

        socket?.on(clientEvent: .error) { data, _ in
            print("❌ Socket error:", data)
        }

        socket?.on("receive-message") { data, _ in
            guard let json = data.first as? [String: Any] else {
                return
            }

            DispatchQueue.main.async {
                onMessage(json)
            }
        }

        socket?.on("online-users") { data, _ in
            guard let users = data.first as? [String] else {
                return
            }

            DispatchQueue.main.async {
                onOnlineUsers(users)
            }
        }
    }
    
    func sendMessage(
        receiverId: String,
        text: String,
        imageUrl: String = "",
        clientId: String = ""
    ) {
        guard socket?.status == .connected else {
            print("❌ Socket not connected")
            return
        }

        let data: [String: Any] = [
            "receiverId": receiverId,
            "text": text,
            "imageUrl": imageUrl,
            "clientId": clientId
        ]

        socket?.emit("send-private-message", data)
    }
}
