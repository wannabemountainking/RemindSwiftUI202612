//
//  Tank.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/26/26.
//

import Foundation


struct Tank {
	let name: String

	@RangeRecorded
}

struct RecordedRange {
	var lowest: Int
	var highest: Int
}

@propertyWrapper
struct RangeRecorded {
	
	private var value: Int
	private var records: [RecordedRange] = []
	private var max: Int
	private var min: Int
	
	var projectedValue: [RecordedRange] { records }
	
	init(wrappedValue: Int, records: [RecordedRange]) {
		self.value = wrappedValue
		self.min = RangeRecorded.getMinimum(value: wrappedValue, records: self.records)
		self.max = RangeRecorded.getMaximum(value: wrappedValue, records: self.records)
		self.records.append(RecordedRange(lowest: wrappedValue, highest: wrappedValue))
	}
	
	var wrappedValue: Int {
		get { value }
		set {
			value = newValue
			self.min = RangeRecorded.getMinimum(value: newValue, records: self.records)
			self.max = RangeRecorded.getMaximum(value: newValue, records: self.records)
			self.records.append(RecordedRange(lowest: newValue, highest: newValue))
		}
	}
	
	private static func getMinimum(value: Int, records: [RecordedRange]) -> Int {
		return Swift.min(records.min(by: { $0.lowest < $1.lowest })?.lowest ?? value, value)
	}
	
	private static func getMaximum(value: Int, records: [RecordedRange]) -> Int {
		return Swift.max(records.max(by: { $0.highest < $1.highest })?.highest ?? value, value)
	}
}
