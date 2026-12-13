//
//  LoginView.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import SwiftUI

struct LoginView: View {
    @State private var inputPassword = ""
    @State private var isAuthenticated = false
    @State private var showError = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("管理者ログイン")
                .font(.title)
                .bold()
            
            SecureField("パスワード", text: $inputPassword)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            Button("ログイン") {
                if inputPassword == PasswordManager.getPassword() {
                    isAuthenticated = true
                    showError = false
                } else {
                    showError = true
                }
            }
            .buttonStyle(.borderedProminent)
            
            if showError {
                Text("パスワードが違います")
                    .foregroundColor(.red)
            }
        }
        .padding()
        .navigationTitle("ログイン")
        .navigationDestination(isPresented: $isAuthenticated) {
            AdminView()
        }
    }
}
