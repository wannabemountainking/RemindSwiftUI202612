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
	
	static let shared: Library = .init()
	
	var booklist: [Book] = []
	
	var booksRead: [Book] {
		booklist.filter { $0.isRead }
	}
	
	private init() { }
	
	func hideBookRead() -> [Book] {
		booklist.filter { $0.isRead == false }
	}
}
