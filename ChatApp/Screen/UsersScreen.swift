//
//  UsersScreen.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//

import SwiftUI

struct UsersScreen: View {

    let currentUserEmail: String
    let token: String

    @StateObject private var vm = UsersViewModel()

    @State private var search = ""
    
    @StateObject private var onlineStore = OnlineUsersStore.shared

    var filteredUsers: [ChatUserDto] {

        vm.users.filter { user in

            let isNotMe =
            user.email != currentUserEmail

            if search.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                return isNotMe
            }

            return isNotMe &&
            (
                user.name?.localizedCaseInsensitiveContains(search) == true ||
                user.email.localizedCaseInsensitiveContains(search)
            )
        }
    }

    var body: some View {

        ZStack {

            LinearGradient(
                colors: [
                    Color(red: 2/255, green: 6/255, blue: 23/255),
                    Color(red: 15/255, green: 23/255, blue: 42/255),
                    Color(red: 17/255, green: 24/255, blue: 39/255)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {

                Spacer()
                    .frame(height: 20)

                Text("QuickChat")
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)

                Spacer()
                    .frame(height: 6)

                Text("Connect with your friends")
                    .foregroundColor(.white.opacity(0.6))

                Spacer()
                    .frame(height: 22)

                HStack(spacing: 12) {

                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.white.opacity(0.7))

                    TextField(
                        "Search users",
                        text: $search
                    )
                    .foregroundColor(.white)
                    .autocorrectionDisabled()
                }
                .padding(.horizontal, 16)
                .frame(height: 56)
                .background(
                    Color.white.opacity(0.08)
                )
                .clipShape(
                    RoundedRectangle(cornerRadius: 22)
                )

                Spacer()
                    .frame(height: 24)

                if vm.loading {

                    Spacer()

                    ProgressView()
                        .tint(.purple)

                    Spacer()

                } else if filteredUsers.isEmpty {

                    Spacer()

                    Text("No users found")
                        .foregroundColor(.white.opacity(0.7))

                    Spacer()

                } else {

                    ScrollView(showsIndicators: false) {

                        LazyVStack(spacing: 14) {

                            ForEach(filteredUsers) { user in

                                NavigationLink {

                                    ChatScreen(
                                        receiverId: user.id,
                                        myUserId: KeychainStore.shared.getUserId() ?? "",
                                        token: token
                                    )

                                } label: {

                                    UserCard(
                                        user: user,
                                        isOnline: onlineStore.isOnline(user.id)
                                    )
                                }
                            }
                        }
                        .padding(.bottom, 20)
                    }
                }
            }
            .padding(.top, 16)
            .padding(.horizontal, 16)
        }
        .task {
            await vm.loadUsers()
        }
        .onAppear {
            vm.connectOnlineUsers(token: token)
        }
    }
}
