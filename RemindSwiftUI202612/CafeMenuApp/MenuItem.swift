//
//  MenuItem.swift
//  RemindSwiftUI202612
//
//  Created by yoonie on 12/16/26.
//

import Foundation
import Observation


enum MenuCategory: CaseIterable {
    case all
    case coffee
    case dessert
    
    var desc: String {
        switch self {
        case .all: return "전체"
        case .coffee: return "커피"
        case .dessert: return "디저트"
        }
    }
}

@Observable
final class MenuItem: Identifiable {
    let id = UUID()
    let name: String
    let category: MenuCategory
    let price: Int
    var isSoldOut: Bool
    
    init(name: String, category: MenuCategory, price: Int, isSoldOut: Bool) {
        self.name = name
        self.category = category
        self.price = price
        self.isSoldOut = isSoldOut
    }
}


