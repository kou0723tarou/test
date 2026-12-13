//
//  SchoolManager.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import Foundation
import Combine

final class SchoolManager: ObservableObject {
    @Published var schools: [School] = [
        School(id: "S001", name: "本校"),
        School(id: "S002", name: "分校")
    ]
    @Published var loggedInSchool: School? = nil
    
    func login(schoolID: String) -> Bool {
        if let school = schools.first(where: { $0.id == schoolID }) {
            loggedInSchool = school
            return true
        }
        return false
    }
}
