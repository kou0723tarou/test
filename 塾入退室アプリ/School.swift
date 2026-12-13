//
//  School.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import Foundation

struct School: Identifiable, Hashable {
    var id: String
    var name: String
    var students: [Student] = []
}

struct Student: Identifiable, Hashable, Codable {
    var id: String
    var name: String
}
