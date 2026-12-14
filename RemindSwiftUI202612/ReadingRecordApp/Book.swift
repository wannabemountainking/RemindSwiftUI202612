//
//  Book.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/10/26.
//

import Foundation
import Observation


/*
 Book 클래스 인스턴스는 참조이므로 Library.booklist 배열의 요소(Book)가 통째로 바퀴어 다른 배열이 되어도 살아남은 Book 클래스 인스턴스들은 이전 booklist의 해당요소의 값이 같이바뀐다.
 */
@Observable
final class Book: Identifiable {
	let id = UUID()
	let title: String
	var isRead: Bool
	
	init(title: String, isRead: Bool) {
		self.title = title
		self.isRead = isRead
	}
}
