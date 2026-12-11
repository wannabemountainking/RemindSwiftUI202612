//
//  Library.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/10/26.
//

import Foundation
import Observation


@Observable
final class Library {
	
	enum ListMode {
		case normal
		case showUnreadOnly
	}
	
	static let shared: Library = .init()
	
	var listMode: ListMode = .normal
	
	var booklist: [Book] = [
		Book(title: "어린 왕자", isRead: true),
		Book(title: "데미안", isRead: false),
		Book(title: "노인과 바다", isRead: true),
		Book(title: "동물농장", isRead: false)
	]
	
	var booksRead: [Book] {
		booklist.filter { $0.isRead == false }
	}
	
	private init() { }
	
	func hidingBooksRead() -> [Book] {
		switch listMode {
		case .normal:
			return booklist
		case .showUnreadOnly:
			return booksRead
		}
	}
}
