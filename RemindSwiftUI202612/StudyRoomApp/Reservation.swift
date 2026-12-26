//
//  Reservation.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/24/26.
//

import Foundation


enum LimitStatus {
	case normal
	case belowMinimum
	case aboveMaximum
}

struct Reservation {
	// @Limited로 people과 hours의 숫자를 통제함. 나아가 $로 각 단계에 따라 출력할 String을 LimitStatus를 이용해 출력
	@Limited(title: "인원", unit: "명", 2...6) var people: Int = 4
	@Limited(title: "시간", unit: "시간", 1...4) var hours: Int = 2
}

@propertyWrapper
struct Limited {
	private let range: ClosedRange<Int>
	private let title: String
	private let unit: String
	private var value: Int
	private var status: LimitStatus = .normal
	
	// message를 내부의 속성 만으로 만들 수 있음
	var message: String {
		switch status {
		case .normal:
			return ""
		case .belowMinimum:
			return "⚠️ 최소 \(self.title)입니다"
		case .aboveMaximum:
			return "⚠️ 최대 \(self.title)입니다"
		}
	}
	
	// $을 통해 projectedValue 즉 status 엿보기, status를 확인하면 이에 따른 안내, 그리고 unit에는 value의 단위가 등장함
	var projectedValue: (title: String, unit: String, message: String) { (title: self.title, unit: self.unit, message: self.message) }
	
	init(wrappedValue: Int, title: String, unit: String, _ range: ClosedRange<Int>) {
		self.title = title
		self.unit = unit
		self.range = range
		(self.status, self.value) = Limited.setNewValue(newValue: wrappedValue, range: range)
	}
	
	// wrappedValue의 set에서 newValue가 어떤 조건에서 value값과 status값을 정하는지 나눔
	var wrappedValue: Int {
		get { value }
		set {
			(self.status, self.value) = Limited.setNewValue(newValue: newValue, range: self.range)
		}
	}
	
	private static func setNewValue(newValue: Int, range: ClosedRange<Int>) -> (status: LimitStatus, value: Int) {
		if range.upperBound < newValue {
			return (status: LimitStatus.aboveMaximum, value: range.upperBound)
		} else if range.upperBound >= newValue && range.lowerBound <= newValue {
			return (status: LimitStatus.normal, value: newValue)
		} else {
			return (status: LimitStatus.belowMinimum, value: range.lowerBound)
		}
	}
}
