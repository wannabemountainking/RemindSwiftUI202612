//
//  Library.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/10/26.
//

import Foundation
import Observation


// 코드의 가독성과 오타 방지를 위해 일반 상태와 안읽은 것만 보여주는 상태를 enum으로 설정.
enum ListMode {
    case normal
    case showUnreadOnly
}

@Observable
final class Library {
	
	var listMode: ListMode = .normal
	
	var booklist: [Book] = [
		Book(title: "어린 왕자", isRead: true),
		Book(title: "데미안", isRead: false),
		Book(title: "노인과 바다", isRead: true),
		Book(title: "동물농장", isRead: false)
	]
	
	var visibleBooks: [Book] {
		booklist.filter { $0.isRead == false }
	}
	
	// Toggle 컴포넌트를 사용하기 위해 unreadOnly 변수 설정 -> listMode와 연동하는 getter와 setter를 가지는 스위치
	// 그런데 이렇게 하는게 가독성이 좋은가는 의문
	var unreadOnly: Bool {
		get {
			listMode == .showUnreadOnly
		}
		set {
			listMode = newValue ? .showUnreadOnly : .normal
		}
	}
	
	// 두 모드에서 직접 booklist를 바꾸지 않고 상황에 따른 두 배열을 각각 리턴하게 하여 메인뷰에서 그 결과값을 바로 사용할 수 있게 함. 
	func hidesRead() -> [Book] {
		switch listMode {
		case .normal:
			return booklist
		case .showUnreadOnly:
			return visibleBooks
		}
	}
	
	func markAllUnread() {
		booklist.forEach { $0.isRead = false }
	}
}
