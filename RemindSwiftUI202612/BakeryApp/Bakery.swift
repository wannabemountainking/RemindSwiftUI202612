//
//  Bakery.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/28/26.
//

import Foundation


struct Bread: Identifiable {
	let id = UUID()
	let name: String
	var price: Int
	var stock: Int
}

struct Bakery {
	var breads: [Bread]	= [
		Bread(name: "소금빵", price: 3000, stock: 2),
		Bread(name: "크루아상", price: 4500, stock: 5),
		Bread(name: "식빵", price: 4000, stock: 1),
		Bread(name: "단팥빵", price: 2000, stock: 3)
	]
	
	var sortOption: SortOption = .shelf
	
	var total: Int {
		self.breads.reduce(0) { $0 + $1.price }
	}
	
	func arrange(by sortingOrder: ((Bread, Bread) -> Bool)?) -> [Bread] {
		if let sortingOrder {
			return self.breads.sorted(by: sortingOrder)
		} else {
			return self.breads
		}
	}
}

// 정렬 선택
enum SortOption: Identifiable, CaseIterable {
	case shelf
	case cheapest
	case mostStock
	
	var id: String {
		switch self {
		case .shelf: return "shelf"
		case .cheapest: return "cheapest"
		case .mostStock: return "mostStock"
		}
	}
	
	var title: String {
		switch self {
		case .shelf: return "진열 순"
		case .cheapest: return "싼 순"
		case .mostStock: return "많이 남은 순"
		}
	}
	
	var sortingOrder: ((Bread, Bread) -> Bool)? {
		switch self {
		case .shelf:
			return nil
		case .cheapest:
			return { first, second in first.price < second.price }
		case .mostStock:
			return { first, second in first.stock > second.stock  }
		}
	}
}
