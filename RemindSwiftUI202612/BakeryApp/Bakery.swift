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
	var breads: [Bread]
	var total: Int
	
	func arrange(sortOption: SortOption, completion: (SortOption) -> [Bread]) -> [Bread] {
		
		completion(sortOption)
		
//		switch sortOption {
//		case .shelf:
//			return breads
//		case .cheapest:
//			return breads.sorted(by: { $0.price < $1.price })
//		case .mostStock:
//			return breads.sorted(by: { $0.stock > $1.stock })
//		}
	}
	
	func order(item: Bread) {
		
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
}
