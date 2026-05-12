//
//  OtpScreen.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//



import SwiftUI

struct OtpScreen: View {
    let email: String
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        ZStack {
            AnimatedBackground()
            
            VStack {
                OtpCard(email: email)
            }
            .padding()
        }
    }
}

#Preview {
    OtpScreen(email: "rakeshvishwas730@gmail.com")
}
