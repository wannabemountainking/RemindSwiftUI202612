//
//  Elevator.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/22/26.
//

import Foundation


struct Elevator {
	let FLOORS: [Int] = [1, 2, 3, 4, 5, 6]
	
	@History var floor: Int = 1
}


@propertyWrapper
struct History {
	private var value: Int
	private var records: [Int] = []
	var projectedValue: [Int] { records }
	
	init(wrappedValue: Int) {
		self.value = wrappedValue
	}
	
	var wrappedValue: Int {
		get { value }
		set {
			if let lastValue = records.last,
			   lastValue != newValue {
				records.append(newValue)
			}
		}
	}

}

