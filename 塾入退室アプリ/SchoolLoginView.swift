//
//  SchoolLoginView.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import SwiftUI

struct SchoolLoginView: View {
    @EnvironmentObject var schoolManager: SchoolManager
    @State private var inputSchoolID = ""
    @State private var loginFailed = false
    @State private var isLoggedIn = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("教室ログイン")
                    .font(.title)
                    .bold()
                
                TextField("学校IDを入力 (例: s001)", text: $inputSchoolID)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
                
                Button("ログイン") {
                    if schoolManager.login(schoolID: inputSchoolID) {
                        loginFailed = false
                        isLoggedIn = true
                    } else {
                        loginFailed = true
                    }
                }
                .buttonStyle(.borderedProminent)
                
                if loginFailed {
                    Text("学校IDが無効です")
                        .foregroundColor(.red)
                }
            }
            .padding()
            .navigationDestination(isPresented: $isLoggedIn) {
                ContentView()
                    .navigationBarBackButtonHidden(true)
            }
        }
    }
}
