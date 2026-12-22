//
//  WordCard.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/21/26.
//

import Foundation


// Trimmed와 Truncated 로직을 담은 구조체
struct WordCard: Identifiable {
	let id = UUID()
	
	@Trimmed var word: String = ""
	@Truncated(12) var meaning: String = ""
}

// propertyWrapper로 WrappedValue 만들기 (set 설정과 init 설정에 주의)
@propertyWrapper
struct Trimmed {
	private var value: String
	
	init(wrappedValue: String) {
		self.value = Trimmed.trim(word: wrappedValue)
	}
	
	var wrappedValue: String {
		get { value }
		set { value = Trimmed.trim(word: newValue) }
	}
	
	private static func trim(word: String) -> String {
		return word.trimmingCharacters(in: .whitespacesAndNewlines)
	}
}


// propertyWrapper로 WrappedValue 만들기 (set 설정과 init 설정에 주의)
@propertyWrapper
struct Truncated {
	private var value: String
	private let numberOfCharacters: Int
	
	init(wrappedValue: String, _ numberOfCharacters: Int) {
		self.value = Truncated.wordCut(word: wrappedValue, through: numberOfCharacters)
		self.numberOfCharacters = numberOfCharacters
	}
	
	var wrappedValue: String {
		get { value }
		set { value = Truncated.wordCut(word: newValue, through: numberOfCharacters) }
	}
	
	private static func wordCut(word: String, through limit : Int) -> String {
		return String(word.prefix(limit))
	}
}
