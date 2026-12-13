//
//  Item.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import Foundation
import SwiftData

@Model
class Item {
    var schoolID: String
    var studentID: String
    var studentName: String
    var type: String
    var timestamp: Date
    
    init(schoolID: String, studentID: String, studentName: String, type: String, timestamp: Date) {
        self.schoolID = schoolID
        self.studentID = studentID
        self.studentName = studentName
        self.type = type
        self.timestamp = timestamp
    }
}
