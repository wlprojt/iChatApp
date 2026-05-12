//
//  UserCard.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//

import SwiftUI

struct UserCard: View {

    let user: ChatUserDto
    let isOnline: Bool

    var body: some View {

        HStack(alignment: .center, spacing: 16) {

            ZStack(alignment: .bottomTrailing) {

                if let image = user.image,
                   !image.isEmpty {

                    AsyncImage(url: URL(string: image)) { phase in

                        switch phase {

                        case .success(let img):

                            img
                                .resizable()
                                .scaledToFill()

                        default:

                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            .purple,
                                            .pink
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                        }

                    }
                    .frame(width: 60, height: 60)
                    .clipShape(Circle())

                } else {

                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    .purple,
                                    .pink
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 60, height: 60)
                        .overlay {

                            Text(
                                String(
                                    (
                                        user.name?.first ??
                                        user.email.first ??
                                        "U"
                                    )
                                )
                                .uppercased()
                            )
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                        }
                }

                Circle()
                    .fill(
                        isOnline
                        ? Color.green
                        : Color.gray
                    )
                    .frame(width: 14, height: 14)
            }

            VStack(
                alignment: .leading,
                spacing: 4
            ) {

                HStack(spacing: 6) {

                    Text(user.name ?? "User")
                        .foregroundColor(.white)
                        .fontWeight(.bold)

                    if user.emailVerified {

                        Image(systemName: "checkmark.seal.fill")
                            .foregroundColor(.blue)
                            .font(.system(size: 16))
                    }
                }

                Text(user.email)
                    .foregroundColor(
                        .white.opacity(0.6)
                    )
                    .font(.caption)
            }

            Spacer()
        }
        .padding(16)
        .background(
            Color.white.opacity(0.08)
        )
        .clipShape(
            RoundedRectangle(cornerRadius: 26)
        )
    }
}
