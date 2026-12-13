//
//  StudentsManager.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import Foundation
import Combine
import SwiftUI

final class StudentsManager: ObservableObject {
    @Published var students: [Student] = [] {
        didSet {
            saveStudents()
        }
    }
    
    private let saveKey = "saved_students_data"
    
    init() {
        loadStudents()
    }
    
    func addStudent(id: String, name: String) {
        guard !students.contains(where: { $0.id == id }),
              !id.isEmpty,
              !name.isEmpty else { return }
        
        students.append(Student(id: id, name: name))
    }
    
    func removeStudent(at offsets: IndexSet) {
        students.remove(atOffsets: offsets)
    }
    
    
    private func saveStudents() {
        if let encoded = try? JSONEncoder().encode(students) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    private func loadStudents() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Student].self, from: data) {
            students = decoded
        } else {
            students = [
                Student(id: "0001", name: "山田太郎")
            ]
        }
    }
}
