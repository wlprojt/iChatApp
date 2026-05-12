//
//  AnimatedBackground.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//


import SwiftUI
import SwiftUI

struct AnimatedBackground: View {

    @State private var offsetX: CGFloat = 0
    @State private var offsetY: CGFloat = 0
    @State private var animate = false

    var body: some View {
        GeometryReader { geo in

            LinearGradient(
                colors: [
                    Color(red: 0.12, green: 0.23, blue: 0.54), // blue
                    Color.blue, // dark
                    Color(red: 0.30, green: 0.10, blue: 0.60)  // purple
                ],
                startPoint: UnitPoint(
                    x: offsetX / geo.size.width,
                    y: offsetY / geo.size.height
                ),
                endPoint: UnitPoint(
                    x: (offsetX + 300) / geo.size.width,
                    y: (offsetY + 300) / geo.size.height
                )
            )
            .ignoresSafeArea()
            .onAppear {

                withAnimation(
                    .linear(duration: 5)
                    .repeatForever(autoreverses: true)
                ) {
                    offsetX = 200
                }

                withAnimation(
                    .linear(duration: 5)
                    .repeatForever(autoreverses: true)
                ) {
                    offsetY = 200
                }
            }
        }
    }
}
