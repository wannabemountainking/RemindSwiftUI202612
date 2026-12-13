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
	
	@State private var selectedFilter: TaskFilter = .allTasks
    
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				HStack(spacing: 100) {
					ForEach(TaskFilter.allCases, id: \.self) { filter in
						Button(filter.description) {
							selectedFilter = filter
						}
						.font(.title2)
						.fontWeight(selectedFilter == filter ? .bold : .regular)
					}
				}
				
				Divider()
				
				VStack(alignment: .leading) {
					ForEach(filteredList(filter: selectedFilter), id: \.id) { task in
						HStack {
							Text("⭐️")
								.opacity(task.isImportant ? 1 : 0)
							Text(task.title)
							Spacer()
							Text(task.isDone ? "☑️" : "🔲")
						}
						.font(.title3)
						.padding(2)
						.frame(maxWidth: .infinity)
						.contentShape(Rectangle())
						.onTapGesture { _ in
							guard var selectedIndex = tasks.firstIndex(where: { $0.id == task.id }) else { return }
							tasks[selectedIndex].isDone.toggle()
						}
					}
				}
				
				Divider()
				
				Text(tasksSummary)
				
				Spacer()
			}
			.padding(30)
			.padding(.vertical, 30)
		}
    }
	
	private var isTasksChangedInTasksNotDone: Bool {
		let taskChanged = tasks.count != tasks.filter {$0.isDone == false}.count
		let filterIsNotTasksNotDone = (selectedFilter != .tasksNotDone)
		return taskChanged || filterIsNotTasksNotDone
	}
	
	private var tasksSummary: String {
		let total = tasks.count
		let tasksDone = tasks.count(where: { $0.isDone == true })
		if isTasksChangedInTasksNotDone {
			return "전체 \(total)개 · 완료 \(tasksDone)개"
		} else {
			return "해당하는 할 일이 없어요"
		}
		
	}
	
	private func filteredList(filter: TaskFilter) -> [TaskItem] {
		switch filter {
		case .allTasks:
			return tasks
		case .importantTasks:
			return tasks.filter { $0.isImportant == true }
		case .tasksNotDone:
			return tasks.filter { $0.isDone == false }
		}
	}
}

#Preview {
    TaskFilterView()
}
