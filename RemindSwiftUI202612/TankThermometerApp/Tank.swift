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
	
	// temperature를 1단위 증가 감소하는 메서드
	mutating func control(temp: TempCtrl) {
		switch temp {
		case .tempDown:
			temperature -= 1
		case .tempUp:
			temperature += 1
		}
	}
	
	// 현재값으로 리셋하기 위해 _temperature로 reset에 접근하여 reset 메서드 실행
	mutating func reset() {
		_temperature.reset()
	}
}

// "+1" "-1" 버튼 구현을 편리하게 하기 위해 만들어진 enum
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
	/*
	RangeRecorded (property wrapper):
	 1. RecordedRange 타입에 지금까지의 최대값, 최소값을 기록함
	 2. wrappedValue: 값이 들어오면(set) 1)값을 value에 넣고 2) 세로 들어온 값을을 recordedRange의 최대 최소값과 비교해서 새로운 최대 최소값으로 3)새롭게 만들어진 RecordedRange 구조체 인스턴스(입력값, value 아님)를 recordedRange에 담음
	 3. projectedValue: recordedRange의 값을 계산속성으로 보여줌(창)
	 4. reset() : 이 함수는 외부에서 RangedRecorded로 감싸진 변수를 "_"로 접근해서 모든 값을 현재값 value로 맞춤("_"는 상자 자체임)
	 5. init: 그냥 초기값을 넣으면 됨. value = wrappedValue, recordedRange = RecordedRange(lowest: wrappedValue, highest: wrappedValue)
	*/
	
	// 저장 속성
	private var value: Int
	private var recordedRange: RecordedRange
	
	// 계산 속성
	var projectedValue: RecordedRange { recordedRange }
	var wrappedValue: Int {
		get { value }
		set {
			value = newValue
			let max = Swift.max(recordedRange.highest, value)
			let min = Swift.min(recordedRange.lowest, value)
			self.recordedRange = RecordedRange(lowest: min, highest: max)
		}
	}

	
	init(wrappedValue: Int) {
		self.value = wrappedValue
		self.recordedRange = RecordedRange(lowest: wrappedValue, highest: wrappedValue)
	}
	

	mutating func reset() {
		self.recordedRange = RecordedRange(lowest: self.value, highest: self.value)
	}
}
