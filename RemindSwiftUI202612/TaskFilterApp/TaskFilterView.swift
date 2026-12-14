//
//  TaskFilterView.swift
//  
//
//  Created by yoonie on 12/13/26.
//

import SwiftUI


// 전체, 중요, 남은 일 로 filter의 조건 분기(switch)를 위한 enum
enum TaskFilter: CaseIterable {
	case allTasks
	case importantTasks
	case tasksLeft
	
	// 각 TaskFilter의 버튼명을 만들기 위한 속성
	var description: String {
		switch self {
		case .allTasks: return "전체"
		case .importantTasks: return "중요"
		case .tasksLeft: return "남은 일"
		}
	}
}

struct TaskItem: Identifiable {
	let id = UUID()
	let title: String
	let isImportant: Bool
	var isDone: Bool
}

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
					if hasTaskItems {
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
					} else {
						Text("해당하는 할 일이 없어요")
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
	
	
	private var hasTaskItems: Bool {
		/*
		 지금 보엳줄 목록이 비었는지 알려주는 Bool 값:
		 filteredList가 비었으면 -> '해당하는 할 일이 없어요'
		 비지 않았으면 -> 거른 목록
		 */
		!filteredList(filter: selectedFilter).isEmpty
	}
	
	private var tasksSummary: String {
		let total = tasks.count
		let tasksDone = tasks.count(where: { $0.isDone == true })
		return "전체 \(total)개 · 완료 \(tasksDone)개"
		
	}
	
	// TaskFilter의 값에 따라서 걸러서 보여주기 위한 목록: 이것은 보여주기 위한 배열값이고 실제 변경은 tasks 에서 실행
	// tasks에서 변경이 실행되면 filteredList 역시 변경되어 적용됨(TaskFilter 값이 변경되면 화면이 인식함)
	private func filteredList(filter: TaskFilter) -> [TaskItem] {
		switch filter {
		case .allTasks:
			return tasks
		case .importantTasks:
			return tasks.filter { $0.isImportant == true }
		case .tasksLeft:
			return tasks.filter { $0.isDone == false }
		}
	}
}

#Preview {
    TaskFilterView()
}
