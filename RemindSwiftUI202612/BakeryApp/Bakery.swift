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

// struct - @State 방식으로 구조체 작동시키기
// Bakery는 빵들 목록, 분류방식, 분류에 따른 배열 메커니즘, 주문 메커니즘을 담는다.
struct Bakery {
	var breads: [Bread]	= [
		Bread(name: "소금빵", price: 3000, stock: 2),
		Bread(name: "크루아상", price: 4500, stock: 5),
		Bread(name: "식빵", price: 4000, stock: 1),
		Bread(name: "단팥빵", price: 2000, stock: 3)
	]
	
	var sortOption: SortOption = .shelf
	
	// 배열 메커니즘: 이것은 분류방식에 따른 배열 메커니즘인데 클로저로 기준을 넘겨주고(기준은 다른 곳의 몫) 그 기준에 따라 분류하는 메서드 (필요한가 싶기도 함)
	func arrange(by sortingOrder: ((Bread, Bread) -> Bool)?) -> [Bread] {
		if let sortingOrder {
			return self.breads.sorted(by: sortingOrder)
		} else {
			return self.breads
		}
	}
	
	// 주문 메커니즘: Bread를 넣으면 성공 시와 실패 시를 함수로 담아 보내고 함수 실행시에 두 경우의 처리 방법을 정하고 진행함
	mutating func order(_ bread: Bread, onSuccess: () -> Void, onFailure: () -> Void) {
		guard let index = breads.firstIndex(where: { $0.id == bread.id }) else {
			print("bread가 breads 배열에 없습니다")
			return
		}
		if breads[index].stock > 0 {
			breads[index].stock -= 1
			onSuccess()
		} else {
			onFailure()
		}
	}
}

// 정렬 선택
// enum은 1)id, title을 통해 순회하며 버튼을 만들고 2)sortingOrder를 통해서 Bakery의 분류에 따른 배열 메커니즘의 로직을 제공함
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
