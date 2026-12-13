//
//  AdminView.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import SwiftUI
import SwiftData

struct AdminView: View {
    @EnvironmentObject var schoolManager: SchoolManager
    @Query(sort: \Item.timestamp, order: .reverse) private var allItems: [Item]
    @Environment(\.dismiss) private var dismiss

    private var currentSchoolLogs: [Item] {
        allItems.filter { $0.schoolID == (schoolManager.loggedInSchool?.id ?? "") }
    }

    var body: some View {
        List {
            Section {
                NavigationLink("入退室履歴") {
                    HistoryView(items: currentSchoolLogs)
                }
                NavigationLink("生徒管理") {
                    AddStudentView()
                }
                NavigationLink("パスワード変更") {
                    PasswordChangeView()
                }
            }
            
            Section {
                Button("管理者ログイン画面に戻る") {
                    dismiss()
                }
                .foregroundColor(.blue)
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("管理者画面")
    }
}
