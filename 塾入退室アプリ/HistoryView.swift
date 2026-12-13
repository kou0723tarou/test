//
//  HistoryView.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import SwiftUI
import SwiftData

struct HistoryView: View {
    @EnvironmentObject var studentsManager: StudentsManager
    var items: [Item]

    @State private var selectedStudentID: String = "ALL"
    
    @State private var isToday: Bool = true 
    @State private var selectedDate: Date = Date()

    var filteredItems: [Item] {
        let studentFiltered = selectedStudentID == "ALL" ? items : items.filter { $0.studentID == selectedStudentID }
        
        let targetDate = isToday ? Date() : selectedDate
        return studentFiltered.filter { item in
            // item.timestampとtargetDateが「同じ日」かどうかを判定
            Calendar.current.isDate(item.timestamp, inSameDayAs: targetDate)
        }
    }

    var body: some View {
        VStack {
            Picker("生徒選択", selection: $selectedStudentID) {
                Text("全員").tag("ALL")
                ForEach(studentsManager.students, id: \.id) { student in
                    Text(student.name).tag(student.id)
                }
            }
            .pickerStyle(.menu)
            .padding(.horizontal)
            .padding(.top)

            Picker("日付選択", selection: $isToday) {
                Text("今日").tag(true)
                Text("日付指定").tag(false)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)

            if !isToday {
                DatePicker("日付を選択", selection: $selectedDate, displayedComponents: .date)
                    .datePickerStyle(.compact)
                    .padding(.horizontal)
                    .padding(.top, 5)
            }

            List(filteredItems) { item in
                VStack(alignment: .leading) {
                    Text("\(item.studentName) - \(item.type)")
                        .font(.headline)
                    Text(item.timestamp, style: .time)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            
            if filteredItems.isEmpty {
                Spacer()
                Text("この日の入退室記録はありません")
                    .foregroundColor(.gray)
                Spacer()
            }
        }
        .navigationTitle("入退室履歴")
        .navigationBarTitleDisplayMode(.inline)
    }
}
