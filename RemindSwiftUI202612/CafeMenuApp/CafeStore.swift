//
//  CafeStore.swift
//  RemindSwiftUI202612
//
//  Created by yoonie on 12/16/26.
//

import Foundation
import Observation



// 카페의 아이템을 저장하고 여러 계산을 총괄하는 모델
@Observable
final class CafeStore {
    
    var menus: [MenuItem] = [
        MenuItem(name: "아메리카노", category: .coffee, price: 4500, isSoldOut: false),
        MenuItem(name: "카페라떼", category: .coffee, price: 5000, isSoldOut: false),
        MenuItem(name: "바닐라라떼", category: .coffee, price: 5500, isSoldOut: true),
        MenuItem(name: "치즈케이크", category: .dessert, price: 6500, isSoldOut: false),
        MenuItem(name: "쿠키", category: .dessert, price: 2500, isSoldOut: false)
    ]
    
    var selectedCategory: MenuCategory = .coffeeAndDessert
    
    var discountRate: Double = 0.0
    
	// visiableItems 는 MenuCategory에 따라 달라지는 거른 결과 값 (원 데이터 : menus)
    var visibleItems: [MenuItem] {
        switch selectedCategory {
        case .coffeeAndDessert: return menus
        case .coffee: return menus.filter { $0.category == .coffee }
        case .dessert: return menus.filter { $0.category == .dessert }
        }
    }
    
	// discountedPercent는 Stepper에 의해 변하는 값을 받아 discountRate을 변경하는 값 (원 데이터: discountRate)
    var discountPercent: Int {
        get {
            return Int((discountRate * 100).rounded())
        }
        set {
            discountRate = Double(newValue) / Double(100)
        }
    }
	
	// menuItem들 중에 품절이 아닌 것들의 개수
	var onSaleCount: Int { menus.count(where: { !$0.isSoldOut }) }
	
	// 모든 menuItem들 개수
	var totalCount: Int { menus.count }
	
	// menuItem을 사용해서 (menuItem의 정가) 할인가를 계산해 알려주는 메서드
	func discounted(menuItem: MenuItem) -> Int {
		let price = menuItem.price
		let roundedPrice = (Double(price) * (1 - discountRate)).rounded()
		return Int(roundedPrice)
	}
}
