//
//  Clamped.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/19/26.
//

import Foundation


enum Action: Int {
	case attacked = 30
	case healed = 25
	case doTheMagic = 20
	case useElixir = 40
}


struct Hero {
	let charactor: String
	var healthPoint: Int
	var magicPoint: Int
}


@propertyWrapper
struct Clamped {
	
	var value: Int
	var range: ClosedRange<Int>
	
	var wrappedValue: Int {
		get { value }
		set { value = valuePositioning(value: self.value, range: self.range) }
	}
	
	init(value: Int, range: ClosedRange<Int>) {
		self.wrappedValue = valuePositioning(value: value, range: range)
		self.range = range
	}
	
	private func valuePositioning(value: Int, range: ClosedRange<Int>) -> Int {
		return min(max(value, range.lowerBound), range.upperBound)
	}
}

