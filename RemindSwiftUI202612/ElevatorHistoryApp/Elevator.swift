//
//  Elevator.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/22/26.
//

import Foundation

// Elevator 구조체: 건물의 층과 현재 층(이 변수 안에 $를 사용해 어떤 경로로 이동했는지 파악 가능)을 담은 데이터
struct Elevator {
	static let FLOORS: [Int] = [1, 2, 3, 4, 5, 6]
	
	@History var floor: Int = 5
}


// Elevator.floor의 속성의 성격에 지금까지 변한 floor(== 현재 층을 각각 담은 배열)를 projectedValue 로 구현함.
@propertyWrapper
struct History {
	private var value: Int
	private var records: [Int]
	// projectedValue는 여기서 계산 프로퍼티로 함으로써 구조체가 굳이 그 기록을 기억하지 않음.(projectedValue는 투명하게 보여주는 창이므로, 단 그 변화는 records에 담김
	var projectedValue: [Int] { records }
	
	// records의 초기값으로 [1]을 넣어서 wrappedValue의 set에서 records.last가 nil이 될 여지를 제거함
	init(wrappedValue: Int) {
		self.value = wrappedValue
		self.records = [self.value]
	}
	
	var wrappedValue: Int {
		get { value }
		set {
			print(newValue)
			self.value = newValue
			guard records.last != newValue else { return }
			records.append(newValue)
			print(records)
		}
	}
}

