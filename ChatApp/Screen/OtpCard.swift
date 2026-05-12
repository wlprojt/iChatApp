//
//  OtpCard.swift
//  ChatApp
//
//  Created by Ricky Vishwas on 11/05/26.
//


import SwiftUI

struct OtpCard: View {
    let email: String
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        ZStack {
            
            ScrollView {
                VStack {
                    Spacer(minLength: 200)
                    
                    GlassCard {
                        VStack(spacing: 20) {
                            Text("Verify OTP")
                                .foregroundColor(.white)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                            
                            Text("Enter the 6-digit code")
                                .foregroundStyle(Color.white.opacity(0.8))
                            
//                            TextField("Enter OTP", text: $authVM.otp)
//                                .keyboardType(.numberPad)
//                                .font(.system(size: 18, weight: .regular))
//                                .foregroundStyle(Color.white.opacity(0.8))
//                                .background(Color.clear)
//                                .overlay {
//                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
//                                        .stroke(Color.white.opacity(0.5), lineWidth: 1)
//                                }
                            
                            OtpTextField(
                                placeholder: "Enter OTP",
                                text: $authVM.otp,
                                isSecure: false,
                                rightIcon: nil,
                                onRightIconTap: nil
                            )
                            .keyboardType(.emailAddress)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled(true)
                            
                            Button("Verify") {
                                Task { await authVM.verifyOtp() }
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(
                                Color(.white.opacity(0.12))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 32)
                                    .stroke(
                                        Color.white.opacity(0.5),
                                        lineWidth: 1
                                    )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 32))
                            
                            
                            Button("Resend OTP") {
                                Task { await authVM.resendOtp() }
                            }
                            .foregroundColor(.white)
                            
                            if let error = authVM.errorMessage {
                                Text(error)
                                    .foregroundColor(.red)
                            }
                        }
                        .padding()
                    }
                }
            }
        }
    }
}


private struct OtpTextField: View {
    let placeholder: String
    @Binding var text: String
    let isSecure: Bool
    let rightIcon: String?
    let onRightIconTap: (() -> Void)?

    var body: some View {
        HStack {
            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                }
            }
            .font(.system(size: 18))
            .foregroundStyle(Color .white.opacity(0.8))
            .padding(.vertical, 14)

            if let rightIcon {
                Button {
                    onRightIconTap?()
                } label: {
                    Image(systemName: rightIcon)
                        .foregroundStyle(Color.white.opacity(0.5))
                        .font(.system(size: 18, weight: .medium))
                        .padding(.leading, 6)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 14)
        .background(Color.clear)
        .overlay {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(Color.white.opacity(0.5), lineWidth: 1)
        }
    }
}
