//
//  Filter.swift
//  
//
//  Created by yoonie on 12/13/26.
//

import Foundation


enum TaskFilter: CaseIterable {
    case allTasks
    case importantTasks
    case tasksNotDone
	
	var description: String {
		switch self {
		case .allTasks: return "전체"
		case .importantTasks: return "중요"
		case .tasksNotDone: return "남은 일"
		}
	}
}

struct TaskItem: Identifiable {
    let id = UUID()
    let title: String
    let isImportant: Bool
    var isDone: Bool
}
