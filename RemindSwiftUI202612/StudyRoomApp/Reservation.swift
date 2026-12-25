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
	
	var currentStatus: String {
		switch self {
		case .normal:
			return ""
		case .belowMinimum:
			return "⚠️ 최소 인원입니다"
		case .aboveMaximum:
			return "⚠️ 최대 인원입니다"
		}
	}
}

struct Reservation {
	// @Limited로 people과 hours의 숫자를 통제함. 나아가 $로 각 단계에 따라 출력할 String을 LimitStatus를 이용해 출력
	@Limited(2...6) var people: Int = 7
	@Limited(1...4) var hours: Int = 2
}

@propertyWrapper
struct Limited {
	private var value: Int
	private let range: ClosedRange<Int>
	private var status: LimitStatus = .normal
	
	// $을 통해 projectedValue 즉 status 엿보기, status를 확인하면 이에 따라 경고내용 등이 등장함
	var projectedValue: LimitStatus { status }
	
	init(wrappedValue: Int, _ range: ClosedRange<Int>) {
		self.value = wrappedValue
		self.range = range
	}
	
	// wrappedValue의 set에서 newValue가 어떤 조건에서 value값과 status값을 정하는지 나눔
	var wrappedValue: Int {
		get { value }
		set {
			if range.upperBound < newValue {
				self.status = .aboveMaximum
				value = range.upperBound
			} else if range.upperBound >= newValue && range.lowerBound <= newValue {
				self.status = .normal
				value = newValue
			} else {
				self.status  = .belowMinimum
				value = range.lowerBound
			}
		}
	}
	
}
