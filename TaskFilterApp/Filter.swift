//
//  Filter.swift
//  
//
//  Created by yoonie on 12/13/26.
//

import Foundation


enum TaskFilter: CaseIterable {
    case allTask
    case importantTask
    case taskNotDone
    
    var id: String {
        switch self {
        case .allTask: return "all"
        case .importantTask: return "important"
        case .taskNotDone: return "taskNotDone"
        }
    }
}

struct TaskItem: Identifiable {
    let id = UUID()
    let title: String
    var isImportant: Bool
    var isDone: Bool
}
