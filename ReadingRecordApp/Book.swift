//
//  Book.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/10/26.
//

import Foundation
import Observation

@Observable
final class Book: Identifiable {
	let id = UUID()
	let title: String
	var isRead: Bool
	
	init(title: String, isRead: Bool) {
		self.title = title
		self.isRead = isRead
	}
	
	var isHideable: Bool {
		self.isRead == false
	}
}
