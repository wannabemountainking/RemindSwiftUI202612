//
//  Clamped.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/19/26.
//

import Foundation


enum Action: CaseIterable {
	case attacked
	case healed
	case doTheMagic
	case useElixir
    
    var id: String {
        switch self {
        case .attacked:
            return "공격 받기"
        case .healed:
            return "회복"
        case .doTheMagic:
            return "마법 쓰기"
        case .useElixir:
            return "마나 물약"
        }
    }
    
    var affectedAmount: Int {
        switch self {
        case .attacked: return -30
        case .healed: return 25
        case .doTheMagic: return -20
        case .useElixir: return 40
        }
    }
}


struct Hero {
	let charactor: String
    let emblem: String
    
    @Clamped(0...100) var hp = 100
    @Clamped(0...50) var mana = 50
}


@propertyWrapper
struct Clamped {
    
	private var value: Int
	private let range: ClosedRange<Int>
	
    init(wrappedValue: Int, _ range: ClosedRange<Int>) {
        self.value = Clamped.getNumber(number: wrappedValue, range)
		self.range = range
	}
    
    var wrappedValue: Int {
        get { value }
        set { value = Clamped.getNumber(number: newValue, self.range) }
    }
    
    private static func getNumber(number: Int, _ range: ClosedRange<Int>) -> Int {
        return min(max(number, range.lowerBound), range.upperBound)
    }
}
