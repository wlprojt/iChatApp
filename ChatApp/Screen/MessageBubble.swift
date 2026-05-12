//
//  MessageBubble.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//

import SwiftUI

struct MessageBubble: View {

    let message: ChatMessage
    let isMe: Bool

    var body: some View {

        HStack {
            if isMe {
                Spacer()
            }

            VStack(
                alignment: isMe ? .trailing : .leading,
                spacing: 4
            ) {
                VStack(alignment: .leading, spacing: 10) {

                    if !message.imageUrl.isEmpty,
                       let uiImage = base64ToUIImage(message.imageUrl) {

                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 220, height: 220)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }

                    if !message.text.isEmpty {
                        Text(message.text)
                            .foregroundColor(.white)
                    }
                }
                .padding(12)
                .background(
                    LinearGradient(
                        colors: isMe
                        ? [.purple, .pink]
                        : [
                            Color(red: 30/255, green: 41/255, blue: 59/255),
                            Color(red: 51/255, green: 65/255, blue: 85/255)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(
                    RoundedRectangle(cornerRadius: 22)
                )

                Text(formatTime(message.time))
                    .font(.caption2)
                    .foregroundColor(.white.opacity(0.4))
            }
            .frame(
                maxWidth: UIScreen.main.bounds.width * 0.75,
                alignment: isMe ? .trailing : .leading
            )

            if !isMe {
                Spacer()
            }
        }
        .frame(maxWidth: .infinity)
    }
}
