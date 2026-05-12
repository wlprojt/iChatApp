//
//  ProfileScreen.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//
    

import SwiftUI

struct ProfileScreen: View {
    var body: some View {
        ZStack {
            AnimatedBackground()

            VStack {
                ProfileCard()
            }
            .padding()
        }
    }
}


#Preview {
    ProfileScreen()
}
