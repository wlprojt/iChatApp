//
//  HomeScreen.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//


import SwiftUI

struct HomeScreen: View {
    var body: some View {
        ZStack {
            AnimatedBackground()

            VStack {
                HomeCard()
            }
            .padding()
        }
    }
}


#Preview {
    HomeScreen()
}
