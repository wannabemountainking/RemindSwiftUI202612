//
//  Clamped.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/19/26.
//

import Foundation


enum BasicStat: String, CaseIterable {
	case health = "체력"
	case mana = "마나"
}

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
	
	var targetStat: BasicStat {
		switch self {
		case .attacked: return .health
		case .healed: return .health
		case .doTheMagic: return .mana
		case .useElixir: return .mana
		}
	}
}


struct Hero {
	static let hpRange: ClosedRange<Int> = 0...100
	static let manaRange: ClosedRange<Int> = 0...50
	
	let charactor: String
    let emblem: String
	
	@Clamped(Self.hpRange) var hp: Int = 150
	@Clamped(Self.manaRange) var mana: Int = -20

	// 지금 물어본 능력치
	func value(of stat: BasicStat) -> Int {
		switch stat {
		case .health:
			return self.hp
		case .mana:
			return self.mana
		}
	}
	
	// 지금 물어본 Stat의 최대값
	func maxValue(of stat: BasicStat) -> Int {
		switch stat {
		case .health:
			return Hero.hpRange.upperBound
		case .mana:
			return Hero.manaRange.upperBound
		}
	}
	
	// 지금 일어난 Action
	mutating func perform(action: Action) {
		switch action.targetStat {
		case .health:
			hp += action.affectedAmount
		case .mana:
			mana += action.affectedAmount
		}
	}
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
