//
//  ForgotPasswordScreen.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//


import SwiftUI

struct ForgotPasswordScreen: View {
    var body: some View {
        ZStack {
            AnimatedBackground()

            VStack {
                ForgotPasswordCard()
            }
            .padding()
        }
    }
}


#Preview {
    ForgotPasswordScreen()
}
