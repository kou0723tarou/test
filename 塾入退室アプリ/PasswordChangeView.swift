//
//  PasswordChangeView.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import SwiftUI

struct PasswordChangeView: View {
    @State private var newPassword = ""

    var body: some View {
        VStack(spacing: 20) {
            SecureField("新しいパスワード", text: $newPassword)
                .textFieldStyle(.roundedBorder)
            Button("変更") {
                PasswordManager.setPassword(newPassword)
                newPassword = ""
            }
            .buttonStyle(.borderedProminent)
            Spacer()
        }
        .padding()
        .navigationTitle("パスワード変更")
    }
}
