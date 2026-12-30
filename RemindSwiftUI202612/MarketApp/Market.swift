//
//  Market.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/30/26.
//

import Foundation


enum MarketFilter: String, Identifiable, CaseIterable {
	case all = "전체"
	case underTenThousand = "1만원 이하"
	case likeNew = "거의 새것"
	
	var id: String {
		switch self {
		case .all:
			return "all"
		case .underTenThousand:
			return "underTenThousand"
		case .likeNew:
			return "likeNew"
		}
	}
	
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
	
	var items: [UsedItem] = []
	var selectedFilter: MarketFilter = .all
	
	func filtered(by condition: ((UsedItem) -> Bool)?) -> [UsedItem] {
		
	}
}


struct UsedItem: Identifiable {
	let id = UUID()
	let name: String
	let price: Int
	let isLikeNew: Bool
}
