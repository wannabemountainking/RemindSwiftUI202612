//
//  Market.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/30/26.
//

import Foundation

// usedItems들 중에 특정 조건으로 필터링 하는 열거형
enum MarketFilter: Identifiable, CaseIterable {
	case all
	case underTenThousand
	case likeNew
	
	var id: String {
		switch self {
		case .all: return "all"
		case .underTenThousand: return "underTenThousand"
		case .likeNew: return "likeNew"
		}
	}
    
    var title: String {
        switch self {
        case .all: return "전체"
        case .underTenThousand: return "1만원 이하"
        case .likeNew: return "거의 새것"
        }
    }
	
    // MarketFilter 열거형의 각 경우에 상응하는 특정 조건이 true or false or nil이 되는 조건을 클로저로 담음
	var condition: ((UsedItem) -> Bool)? {
		switch self {
		case .all:
			return nil
		case .underTenThousand:
			return { item in item.price <= 10_000 }
		case .likeNew:
			return { item in item.isLikeNew }
		}
	}
}

struct Market {
	
	var items: [UsedItem] = [
        UsedItem(name: "의자", price: 8000, isLikeNew: true),
        UsedItem(name: "책상", price: 30000, isLikeNew: false),
        UsedItem(name: "스탠드", price: 12000, isLikeNew: true),
        UsedItem(name: "선반", price: 9000, isLikeNew: false)
    ]
	var selectedFilter: MarketFilter = .all
	
    var numberOfItems: Int { // market의 items의 조건에 맞는 item들의 갯수
        return filtered(by: selectedFilter.condition).count
    }
	
    // 클로저로 true or false의 조건을 받는 매개변수 condition을 받으면 (없는 경우도 포함) condition을 넣어 거르는 메서드
    func filtered(by condition: ((UsedItem) -> Bool)?) -> [UsedItem] {
        if let condition {
            return items.filter(condition)
        } else {
            return items
        }
	}
}


struct UsedItem: Identifiable {
	let id = UUID()
	let name: String
	let price: Int
	let isLikeNew: Bool
}
