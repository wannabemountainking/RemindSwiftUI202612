//
//  CafeStore.swift
//  RemindSwiftUI202612
//
//  Created by yoonie on 12/16/26.
//

import Foundation
import Observation


@Observable
final class CafeStore {
    
    var menus: [MenuItem] = [
        MenuItem(name: "아메리카노", category: .coffee, price: 4500, isSoldOut: false),
        MenuItem(name: "카페라떼", category: .coffee, price: 5000, isSoldOut: false),
        MenuItem(name: "바닐라라떼", category: .coffee, price: 5500, isSoldOut: true),
        MenuItem(name: "치즈케이크", category: .dessert, price: 6500, isSoldOut: false),
        MenuItem(name: "쿠키", category: .dessert, price: 2500, isSoldOut: false)
    ]
    
    var selectedCategory: MenuCategory = .all
    
    var discountRate: Double = 0.0
    
    var visibleItems: [MenuItem] {
        switch selectedCategory {
        case .all: return menus
        case .coffee: return menus.filter { $0.category == .coffee }
        case .dessert: return menus.filter { $0.category == .dessert }
        }
    }
    
    var discountPercent: Int {
        get {
            return Int((discountRate * 100).rounded())
        }
        set {
            discountRate = Double(newValue) / Double(100)
        }
    }
}
