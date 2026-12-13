//
//  AddStudentView.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import SwiftUI

struct AddStudentView: View {
    @EnvironmentObject var studentsManager: StudentsManager
    @State private var studentID = ""
    @State private var studentName = ""

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 15) {
                TextField("生徒番号", text: $studentID)
                    .textFieldStyle(.roundedBorder)
                TextField("名前", text: $studentName)
                    .textFieldStyle(.roundedBorder)
                
                Button("追加") {
                    studentsManager.addStudent(id: studentID, name: studentName)
                    studentID = ""
                    studentName = ""
                }
                .buttonStyle(.borderedProminent)
                .disabled(studentID.isEmpty || studentName.isEmpty) 
            .padding()
            
            Divider()
            
            List {
                ForEach(studentsManager.students) { student in
                    HStack {
                        Text(student.id)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .frame(width: 60, alignment: .leading)
                        Text(student.name)
                            .font(.headline)
                    }
                }
                .onDelete(perform: deleteStudent)
            }
            .listStyle(.plain)
        }
        .navigationTitle("生徒管理")
    }
    private func deleteStudent(at offsets: IndexSet) {
        studentsManager.removeStudent(at: offsets)
    }
}
