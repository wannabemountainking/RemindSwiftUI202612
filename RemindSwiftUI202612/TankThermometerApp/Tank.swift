//
//  Tank.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/26/26.
//

import Foundation


struct Tank {
	let id = UUID()
	let name: String
	@RangeRecorded var temperature: Int
	
	mutating func control(temp: TempCtrl) {
		switch temp {
		case .tempDown:
			temperature -= 1
		case .tempUp:
			temperature += 1
		}
	}
	
	mutating func reset() {
		_temperature.reset()
	}
}

enum TempCtrl: String, Identifiable, CaseIterable {
	case tempDown = "-1"
	case tempUp = "+1"
	
	var id: String {
		switch self {
		case .tempUp: return "temperature up"
		case .tempDown: return "temperature down"
		}
	}
}

struct RecordedRange {
	var lowest: Int
	var highest: Int
}

@propertyWrapper
struct RangeRecorded {
	
	private var value: Int
	private var recordedRange: RecordedRange
	private var max: Int
	private var min: Int
	
	
	var projectedValue: RecordedRange { recordedRange }
	
	init(wrappedValue: Int) {
		self.value = wrappedValue
		let valueNeue = Self.getNewValue(
			value: wrappedValue,
			recordedRange: RecordedRange(lowest: wrappedValue, highest: wrappedValue)
		)
		self.max = valueNeue.max
		self.min = valueNeue.min
		self.recordedRange = valueNeue.record
		
	}
	
	var wrappedValue: Int {
		get { value }
		set {
			value = newValue
			let valueNeue = Self.getNewValue(value: newValue, recordedRange: self.recordedRange)
			self.max = valueNeue.max
			self.min = valueNeue.min
			self.recordedRange = valueNeue.record
		}
	}
	
	mutating func reset() {
		self.max = self.value
		self.min = self.value
		self.recordedRange = RecordedRange(lowest: self.value, highest: self.value)
	}
	
	private static func getNewValue(value: Int, recordedRange: RecordedRange) -> (max: Int, min: Int, record: RecordedRange) {
		let max = Swift.max(recordedRange.highest, value)
		let min = Swift.min(recordedRange.lowest, value)
		let record = RecordedRange(lowest: min, highest: max)
		return (max: max, min: min,  record: record)
	}
}
