//
//  TaskFilterView.swift
//  
//
//  Created by yoonie on 12/13/26.
//

import SwiftUI

struct TaskFilterView: View {
    
    @State private var tasks: [TaskItem] = [
        TaskItem(title: "보고서 쓰기", isImportant: true, isDone: false),
        TaskItem(title: "장보기", isImportant: false, isDone: true),
        TaskItem(title: "병원 예약", isImportant: true, isDone: false),
        TaskItem(title: "책 반납", isImportant: false, isDone: false)
    ]
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    TaskFilterView()
}
