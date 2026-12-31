//
//  LockerRoom.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/31/26.
//

import Foundation

struct Locker: Identifiable {
	let id = UUID()
	let number: Int
	var isUsed: Bool
	var status: String { isUsed ? "사용 중" : "비었음" }
}


struct LockerRoom {
	var lockers: [Locker] = [
		Locker(number: 1, isUsed: false),
		Locker(number: 2, isUsed: true),
		Locker(number: 3, isUsed: false),
		Locker(number: 4, isUsed: false),
		Locker(number: 5, isUsed: true),
		Locker(number: 6, isUsed: false)
	]
	
	// 사물함이 사용중이면 onFailure()로 안내문구 변경, 미사용 중이면 사물함을 isUsed = true로 하고 onSuccess()로 안내문구 변경
	mutating func assign(_ number: Int, onSuccess: () -> Void, onFailure: () -> Void) {
		guard let index = lockers.firstIndex(where: { $0.number == number }) else {return}
		if lockers[index].isUsed {
			onFailure()
		} else {
			lockers[index].isUsed = true
			onSuccess()
		}
	}
	
}
