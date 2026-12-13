//
//  ContentView.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import SwiftUI
import SwiftData
import Combine

struct ContentView: View {
    @EnvironmentObject var schoolManager: SchoolManager
    @EnvironmentObject var studentsManager: StudentsManager
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Item.timestamp, order: .forward) private var allItems: [Item]

    private var currentSchoolLogs: [Item] {
        allItems.filter { $0.schoolID == (schoolManager.loggedInSchool?.id ?? "") }
    }

    @State private var inputID = ""
    @State private var currentTime = Date()
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 25) {
            Text("打刻画面 - \(schoolManager.loggedInSchool?.name ?? "")")
                .font(.title2)
                .bold()
            
            Text(formatDate(currentTime))
                .font(.headline)
            Text(formatTime(currentTime))
                .font(.system(size: 40, weight: .bold))
                .onReceive(timer) { input in
                    currentTime = input
                }
            
            TextField("生徒番号を入力 (例: 0001)", text: $inputID)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            let currentStudent = studentsManager.students.first(where: { $0.id == inputID })
            
            Text(currentStudent?.name ?? "該当なし")
                .font(.system(size: 42, weight: .bold))
                .foregroundColor(currentStudent == nil ? .red : .blue)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(15)
                .padding(.horizontal)

            HStack(spacing: 20) {
                Button("入室") {
                    addItem(type: "入室")
                }
                .buttonStyle(.borderedProminent)
                .disabled(!canEnter())

                Button("退室") {
                    addItem(type: "退室")
                }
                .buttonStyle(.bordered)
                .disabled(!canExit())
            }
            
            Spacer()
            
            NavigationLink("管理者画面") {
                LoginView()
            }
            .font(.footnote)
            .foregroundColor(.gray)
            .padding(.bottom)
        }
        .padding()
        .navigationTitle("打刻")
        .navigationBarTitleDisplayMode(.inline)
    }

    func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "yyyy年M月d日 (E)"
        return formatter.string(from: date)
    }

    func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ja_JP")
        formatter.dateFormat = "HH:mm:ss"
        return formatter.string(from: date)
    }

    private func addItem(type: String) {
        guard let schoolID = schoolManager.loggedInSchool?.id else { return }
        guard let student = studentsManager.students.first(where: { $0.id == inputID }) else { return }
        if type == "入室" && !canEnter() { return }
        if type == "退室" && !canExit() { return }

        let newItem = Item(schoolID: schoolID, studentID: student.id, studentName: student.name, type: type, timestamp: Date())
        modelContext.insert(newItem)
        inputID = ""
    }

    private func canEnter() -> Bool {
        guard let student = studentsManager.students.first(where: { $0.id == inputID }) else { return false }
        let lastLog = currentSchoolLogs.filter { $0.studentID == student.id }.last
        return lastLog?.type != "入室"
    }

    private func canExit() -> Bool {
        guard let student = studentsManager.students.first(where: { $0.id == inputID }) else { return false }
        let lastLog = currentSchoolLogs.filter { $0.studentID == student.id }.last
        return lastLog?.type == "入室"
    }
}
